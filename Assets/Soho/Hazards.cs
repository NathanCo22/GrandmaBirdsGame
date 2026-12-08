
using UnityEngine;
using UnityEngine.Events;

namespace Yousset
{
    public class Hazards : MonoBehaviour
    {
        public enum HazardMode
        {
            KillOnContact,
            KillIfTooFast,
            StopBird,
            EventZone
        }

        [Header("Hazard Settings")]
        public HazardMode hazardMode = HazardMode.KillOnContact;

        [Header("Speed Threshold")]
        [Tooltip("Minimum bird speed required to trigger the hazard.")]
        public float speedThreshold = 10f;

        [Header("Stop Settings")]
        [Tooltip("Duration of the movement lock in seconds.")]
        public float stopDuration = 2f;

        [Header("Events")]
        [Tooltip("Invoked when a kill condition is satisfied.")]
        public UnityEvent onKillTriggered;

        [Tooltip("Invoked when the bird is stopped.")]
        public UnityEvent onStopTriggered;
        public UnityEvent onEventZone;

        private void OnTriggerEnter(Collider other)
        {
            BirdController bird = other.GetComponentInParent<BirdController>();
            BirdDeathSystem birdDie = other.GetComponentInParent<BirdDeathSystem>();

            if (bird == null)
                return;

            switch (hazardMode)
            {
                case HazardMode.KillOnContact:

                    onKillTriggered?.Invoke();
                    birdDie.Die();

                    break;

                case HazardMode.KillIfTooFast:

                    if (bird.CurrentSpeed >= speedThreshold)
                    {
                        onKillTriggered?.Invoke();
                        birdDie.Die();
                        
                    }

                    break;

                case HazardMode.StopBird:

                    bird.StopMovement(stopDuration);

                    onStopTriggered?.Invoke();

                    break;

                case HazardMode.EventZone:

                    onEventZone?.Invoke();

                    break;
            }
        }
    }
}
