#include "contiki.h"
#include "lwm2m-object.h"
#include "lwm2m-engine.h"
#include "er-coap-engine.h"
#include <stdint.h>
#define DEVICE_MANUFACTURER "Cedint"
/* callbacks ----------------------------------------------------------- */



/* recursos ------------------------------------------------------------ */
LWM2M_RESOURCES(ucifi_dev_resources,
  /* ID 2  Manufacturer identifier  (R) */
				LWM2M_RESOURCE_STRING(2, DEVICE_MANUFACTURER),

				);

/* instancia y objeto -------------------------------------------------- */
LWM2M_INSTANCES(ucifi_dev_instances,
				LWM2M_INSTANCE(0, ucifi_dev_resources));

LWM2M_OBJECT(ucifi_dev, 3410, ucifi_dev_instances);


void
ipso_ucifi_init(void)
{
  /* register this device and its s handlers - the handlers automatically
     sends in the object to handle */
  lwm2m_engine_register_object(&ucifi_dev);


}
