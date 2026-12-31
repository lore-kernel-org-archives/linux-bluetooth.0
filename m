Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732102;
	b=UJnDy2m24ZM9VYLcANgNQuqk91Rs/GQZnj7uwR4arOFhwiJ/VFsCgdxxXyOY6RUAo1v7
	 qQADZ+Ue4aUfusHJhhhMPQeFkp9iSnUmkJns3uoo4buggI3R9Xut86pVxUB/hPId/q38Y
	 xKAm+k0LBiMNRUlNhvwSsTniq2oJhmURt+piDv1S6JQQxc0N5065fq9qSSpAu7pp63VuL
	 wnyWiH2qTkqYe0yCHP9MBA4SAy4sgvrS/Bm2RfH3M1fUTX4asUUVYNNxVOITeS+00W3qE
	 kJRhxyllkOdMyoInmmq5pnzTM0N3DMBGJVez4KkoCU5HJZ5vAprK7D23ZN2kq5NG9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732102;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZQBZHCT2UGYTcOM0AxBO/8ZmYqEAprK3V0HeN8MMG48=;
	b=EASzIoZtdSaKBlKeRSsoCJDNu4r/7fk9SipGMi4zTiNWm5Z3bXv+jRCo6q7Ub+XrGPTU
	 89iqqcHtgfjRVghBQZSfi+GWBMHRa/4baiU3680VyJzmKUT/1SP+E5dVtcl+dGL3BhDKP
	 XGSJc71ZzuYqeE4A/+K7aCrjir6egBg5x1AVjv6YXfBrOuGB5BHUhacW+9I8ugqlqQ5u9
	 uGpD9d1otniWl5uK722RPsnsz3wz3iu4MnvlT4OaqOpRCA7AZEj40S9Ieun5fODCF9c2b
	 pIOHGlbomhUFqd6rJ9aTCt8ZOSLIFt3u7xH8iYTQzD3Uo3mydPM/AoTvCnMKf1JoBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=5pypze2fd5cxhiftujnkinhj64.protonmail2 header.b=o0gqaEGa;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45756606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 15:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45756606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=5pypze2fd5cxhiftujnkinhj64.protonmail2 header.b=o0gqaEGa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=5pypze2fd5cxhiftujnkinhj64.protonmail2; t=1798732099;
	x=1798991299; bh=ZQBZHCT2UGYTcOM0AxBO/8ZmYqEAprK3V0HeN8MMG48=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=o0gqaEGahdkREKh129ZmHl460uzr5BgZNY7jOpNu4j88J8VRUQ2lt6bL4ghBeOUS8
	 QKNkJVwBiZuDdtVQzZevojwD/JOqXF0Dp/AfExjX1chkwfo9vrQrT1bFwAtntt6a7B
	 aD/wV71vNEW1NJ0r13LRxYnbvAjEdjDeZfMUFdotSaL8z6po/g1KpsT5eoYoaOsGAO
	 G8MTc9JiuNyratQ+7xo6XJIRYKCV6kh2wblJMBQMB8EPwnuMMvDT/LsKCUH5TD2h8k
	 +F5nIomW9Yk7qIndifyb67dB/b5S7o1Pom2TM36YeOiU0jgJ/JBC+1N7Xt4NrptkDQ
	 y3F1e+scyB4YQ==
Date: Thu, 31 Dec 2026 15:48:13 +0000
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
From: Derya Silahtar <ddpasa@proton.me>
Cc: Pauli Virtanen <pav@iki.fi>, "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
Subject: Re: [PATCH BlueZ] a2dp: Fix silent playback on dual-role Bluetooth devices
Message-ID: <aPGd3H8fDtiCfdOquEQ3TvvdUpdUP0RcpCqu2O9yMHeJShsPIBpVRkMTI0jOTrf5mh-KQBRvhkFQEJWPUwzzuExNlwUBFZ3U6CavBxyx2v4=@proton.me>
In-Reply-To: <CABBYNZLT04xVUZXGYXTbv6e2WZwHmxC6sORwujkHiqcOG4UD_A@mail.gmail.com>
References: <YY34FE-GAA6ctlRsvzgulObgMlqKn6XmC_kOiafSFUC2FnOpHinS6o-6fFCuJUBP4HMNiAok8ZQZFBTbsQRAGpgBZLv-LPNBwuBvthAd45E=@proton.me> <CABBYNZLT04xVUZXGYXTbv6e2WZwHmxC6sORwujkHiqcOG4UD_A@mail.gmail.com>
Feedback-ID: 244657776:user:proton
X-Pm-Message-ID: 248025fbf1868ec45245339dd0b534bd67749499
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello Luiz,

I have an alternative patch (see next below), maybe this is a better approa=
ch?

-Derya


[PATCH BlueZ] a2dp: Reject Source profile on rendering-only devices

A remote A2DP device may advertise both Source and Sink roles while its
Class of Device only sets Rendering. Auto-connecting the Source role
then opens a reverse stream after the playback stream is ready and can
silence or wedge the device.

Reject that contradictory Source profile while probing the device. Add a
functional test that retains the Source SDP record but removes its
Capturing class hint and verifies only the playback transport is
created.

Fixes: eda4262191ba ("audio: Fix stale AVDTP connecting state")
Link: https://github.com/bluez/bluez/issues/2786
Link: https://github.com/bluez/bluez/issues/3088
Assisted-by: OpenCode:Qwen4-35B-A3B
---
 profiles/audio/a2dp.c        | 11 +++++
 test/functional/test_a2dp.py | 79 ++++++++++++++++++++++++++++++++++++
 2 files changed, 90 insertions(+)

diff --git a/profiles/audio/a2dp.c b/profiles/audio/a2dp.c
index d4d100986..d1b3e1446 100644
--- a/profiles/audio/a2dp.c
+++ b/profiles/audio/a2dp.c
@@ -61,6 +61,9 @@
=20
 #define AVDTP_PSM 25
=20
+#define COD_RENDERING=09BIT(18)
+#define COD_CAPTURING=09BIT(19)
+
 #define MEDIA_ENDPOINT_INTERFACE "org.bluez.MediaEndpoint1"
=20
 struct a2dp_stream {
@@ -3654,9 +3657,17 @@ const char *a2dp_setup_remote_path(struct a2dp_setup=
 *setup)
 static int a2dp_source_probe(struct btd_service *service)
 {
 =09struct btd_device *dev =3D btd_service_get_device(service);
+=09uint32_t class =3D btd_device_get_class(dev);
=20
 =09DBG("path %s", device_get_path(dev));
=20
+=09/*
+=09 * A2DP requires Source devices to advertise Capturing. Ignore the
+=09 * contradictory Source record of an explicitly rendering-only peer.
+=09 */
+=09if ((class & (COD_RENDERING | COD_CAPTURING)) =3D=3D COD_RENDERING)
+=09=09return -ENOTSUP;
+
 =09source_init(service);
=20
 =09return 0;
diff --git a/test/functional/test_a2dp.py b/test/functional/test_a2dp.py
index f76bd13fc..874375660 100644
--- a/test/functional/test_a2dp.py
+++ b/test/functional/test_a2dp.py
@@ -5,6 +5,7 @@ Tests for A2DP using bluetoothctl in VM instances
 """
=20
 import logging
+import re
 import signal
 import socket
 import subprocess
@@ -21,6 +22,7 @@ from pytest_bluezenv import (
     get_dbus,
     host_config,
     mainloop_wrap,
+    run,
     wait_until,
 )
 from pytest_bluezenv.utils import bluez_src_dir
@@ -36,6 +38,9 @@ pytestmark =3D [pytest.mark.vm]
 A2DP_SOURCE_UUID =3D "0000110a-0000-1000-8000-00805f9b34fb"
 A2DP_SINK_UUID =3D "0000110b-0000-1000-8000-00805f9b34fb"
=20
+COD_RENDERING =3D 1 << 18
+COD_CAPTURING =3D 1 << 19
+
 TRANSPORT_RE =3D r"Transport (/org/bluez/\S+/fd\d+)"
=20
=20
@@ -68,6 +73,57 @@ def start_bluetoothctl(host, init_script):
     return ctl
=20
=20
+def start_bluetoothctl_dual_role(host):
+    """Start bluetoothctl with both A2DP roles registered."""
+    exe =3D find_exe("client", "bluetoothctl")
+    ctl =3D host.pexpect.spawn([exe])
+
+    ctl.send("power on\n")
+    ctl.expect("Changing power on succeeded")
+
+    for index, uuid in enumerate((A2DP_SINK_UUID, A2DP_SOURCE_UUID)):
+        ctl.send(f"endpoint.register {uuid} 0x00\n")
+        ctl.expect(r"Auto Accept \(yes/no\):")
+        ctl.send("y\n")
+        ctl.expect(r"Max Transports \(auto/value\):")
+        ctl.send("a\n")
+        ctl.expect(f"Endpoint /local/endpoint/ep{index} registered")
+
+    return ctl
+
+
+def remove_local_uuid(host, uuid):
+    """Remove a kernel CoD/UUID hint without removing its SDP record."""
+    btmgmt =3D find_exe("tools", "btmgmt")
+    result =3D host.call(
+        run,
+        [btmgmt, "--index", "0", "rm-uuid", uuid],
+        stdout=3Dsubprocess.PIPE,
+        stderr=3Dsubprocess.STDOUT,
+        stdin=3Dsubprocess.DEVNULL,
+        encoding=3D"utf-8",
+    )
+    assert result.returncode =3D=3D 0, result.stdout
+
+    match =3D re.search(r"Class 0x([0-9a-f]+)", result.stdout, re.IGNORECA=
SE)
+    assert match, result.stdout
+    return int(match.group(1), 16)
+
+
+@mainloop_wrap
+def transport_uuids():
+    """Return the UUID of every MediaTransport1 object of the host."""
+    objects =3D dbus.Interface(
+        get_dbus().get_object("org.bluez", "/"),
+        "org.freedesktop.DBus.ObjectManager",
+    ).GetManagedObjects()
+    return [
+        str(props["org.bluez.MediaTransport1"]["UUID"])
+        for props in objects.values()
+        if "org.bluez.MediaTransport1" in props
+    ]
+
+
 def pair(host0, ctl0, host1, ctl1):
     ctl0.send("scan on\n")
     ctl0.expect(f"Controller {host0.bdaddr.upper()} Discovering: yes")
@@ -166,6 +222,29 @@ def test_a2dp_transport_acquire(a2dp_hosts):
     source.expect(f"Transport {transport} State: active")
=20
=20
+@a2dp_host_config
+def test_a2dp_rendering_only_dual_role(hosts):
+    host0, host1 =3D hosts
+
+    source =3D start_bluetoothctl_dual_role(host0)
+    sink =3D start_bluetoothctl_dual_role(host1)
+
+    # Keep the Source SDP record, but remove its service-class hint to
+    # simulate a rendering-only speaker which incorrectly advertises both
+    # A2DP roles.
+    class_of_device =3D remove_local_uuid(host1, A2DP_SOURCE_UUID)
+    assert class_of_device & COD_RENDERING
+    assert not class_of_device & COD_CAPTURING
+
+    pair(host0, source, host1, sink)
+
+    source.send(f"connect {host1.bdaddr}\n")
+    source.expect("Connection successful")
+
+    uuids =3D host0.call(transport_uuids)
+    assert sorted(uuids) =3D=3D [A2DP_SOURCE_UUID]
+
+
 def start_bluetoothctl_manual_sink(host):
     """
     Start bluetoothctl registering an A2DP Sink endpoint that does not
--=20
2.98.0




On Wednesday, December 30th, 2026 at 5:45 PM, Luiz Augusto von Dentz <luiz.=
dentz@gmail.com> wrote:

> Hi Derya,
>=20
> On Wed, Dec 30, 2026 at 8:50=E2=80=AFAM Derya Silahtar <ddpasa@proton.me>=
 wrote:
> >
> > Since BlueZ 5.88, many Bluetooth audio devices connect successfully
> > but produce no audible sound, despite the audio transport being active
> > and media packets being transmitted normally.
> >
> > These devices advertise both A2DP Sink and Source roles. Configuring
> > both transports simultaneously causes some devices to stop rendering
> > audio or reject subsequent playback requests.
> >
> > This commit introduces a mechanism allowing profiles to skip redundant
> > automatic connections. For A2DP, when the remote device has
> > successfully connected as an Audio Sink and its Class of Device has
> > the Rendering bit set and the Capturing bit clear, BlueZ skips
> > automatically establishing the reverse Audio Source connection.
> >
> > Fixes: eda4262191ba ("audio: Fix stale AVDTP connecting state")
> > Link: https://github.com/bluez/bluez/issues/2786
> > Link: https://github.com/bluez/bluez/issues/3088
> > Assisted-by: OpenCode:Qwen4-35B-A3B
> > ---
> >  profiles/audio/a2dp.c | 23 +++++++++++++++++++++++
> >  src/device.c          | 21 ++++++++++++++-------
> >  src/profile.h         |  6 ++++++
> >  3 files changed, 43 insertions(+), 7 deletions(-)
> >
> > diff --git a/profiles/audio/a2dp.c b/profiles/audio/a2dp.c
> > index d4d100986..58d2e11bf 100644
> > --- a/profiles/audio/a2dp.c
> > +++ b/profiles/audio/a2dp.c
> > @@ -61,6 +61,9 @@
> >
> >  #define AVDTP_PSM 25
> >
> > +#define COD_RENDERING BIT(18)
> > +#define COD_CAPTURING BIT(19)
> > +
> >  #define MEDIA_ENDPOINT_INTERFACE "org.bluez.MediaEndpoint1"
> >
> >  struct a2dp_stream {
> > @@ -3681,6 +3684,25 @@ static void a2dp_sink_remove(struct btd_service =
*service)
> >         sink_unregister(service);
> >  }
> >
> > +static bool skip_source_auto_connect(struct btd_service *service)
> > +{
> > +       struct btd_device *dev =3D btd_service_get_device(service);
> > +       uint32_t class =3D btd_device_get_class(dev);
> > +       struct btd_service *sink;
> > +
> > +       /*
> > +        * Some speakers advertise both roles but stop playing when bot=
h
> > +        * streams are opened. A2DP 1.4 section 5.5.1 requires a source
> > +        * to set Capturing. Prefer a working sink on rendering-only pe=
ers.
> > +        */
> > +       if (!(class & COD_RENDERING) || (class & COD_CAPTURING))
> > +               return false;
> > +
> > +       sink =3D btd_device_get_service(dev, A2DP_SINK_UUID);
> > +       return sink && btd_service_get_state(sink) =3D=3D
> > +                                               BTD_SERVICE_STATE_CONNE=
CTED;
> > +}
> > +
> >  static int a2dp_source_connect(struct btd_service *service)
> >  {
> >         struct btd_device *dev =3D btd_service_get_device(service);
> > @@ -3867,6 +3889,7 @@ static struct btd_profile a2dp_source_profile =3D=
 {
> >         .device_remove  =3D a2dp_source_remove,
> >
> >         .auto_connect   =3D true,
> > +       .skip_auto_connect =3D skip_source_auto_connect,
> >         .connect        =3D a2dp_source_connect,
> >         .disconnect     =3D a2dp_source_disconnect,
> >
> > diff --git a/src/device.c b/src/device.c
> > index 062c99011..2f8b7ad67 100644
> > --- a/src/device.c
> > +++ b/src/device.c
> > @@ -2417,15 +2417,22 @@ static DBusMessage *dev_disconnect(DBusConnecti=
on *conn, DBusMessage *msg,
> >         return NULL;
> >  }
> >
> > -static int connect_next(struct btd_device *dev)
> > +static int connect_next(struct btd_device *dev, bool auto_connect)
> >  {
> >         struct btd_service *service;
> > +       struct btd_profile *p;
> >         int err =3D -ENOENT;
> >
> >         while (dev->pending) {
> >                 service =3D dev->pending->data;
> > +               p =3D btd_service_get_profile(service);
> > +
> > +               if (auto_connect && p->skip_auto_connect &&
> > +                                               p->skip_auto_connect(se=
rvice))
> > +                       err =3D -EALREADY;
> > +               else
> > +                       err =3D btd_service_connect(service);
>=20
> It should get to this. It should probably stop at probe since the
> record doesn't set the correct bits. That said, I wonder if we need a
> conflicts field, because the way AVDTP streams are established can
> create confusion. Since they all use the same PSM having more than one
> stream is not really specified. That is why we don't create multiple
> streams when multiple codecs are supported (one for each SEP), so we
> have to tear down and reconfigure.
>=20
> That said I think @Pauli Virtanen have fixed something similar in the
> past by ordering the profiles, so only the first match creates the
> stream. I'm not sure how this reappeared with 5.88. We might want to
> create a functional test to reproduce this and avoid reintroducing it
> in the future.
>=20
> >
> > -               err =3D btd_service_connect(service);
> >                 if (!err)
> >                         return 0;
> >
> > @@ -2471,7 +2478,7 @@ static void device_profile_connected(struct btd_d=
evice *dev,
> >         if (profile !=3D btd_service_get_profile(pending))
> >                 return;
> >
> > -       if (connect_next(dev) =3D=3D 0)
> > +       if (connect_next(dev, true) =3D=3D 0)
> >                 return;
> >
> >  done:
> > @@ -2806,7 +2813,7 @@ static void device_browse_cb(struct btd_device *d=
ev, int err, void *user_data)
> >         /* If there are not errors with discovery proceed conecting ser=
vices */
> >         if (!err) {
> >                 dev->pending =3D create_pending_list(dev, NULL);
> > -               connect_next(dev);
> > +               connect_next(dev, true);
> >         }
> >  }
> >
> > @@ -2854,7 +2861,7 @@ int btd_device_connect_services(struct btd_device=
 *dev, GSList *services)
> >                 dev->pending =3D create_pending_list(dev, NULL);
> >         }
> >
> > -       return connect_next(dev);
> > +       return connect_next(dev, true);
> >  }
> >
> >  DBusMessage *device_connect_profiles(struct btd_device *dev,
> > @@ -2895,7 +2902,7 @@ DBusMessage *device_connect_profiles(struct btd_d=
evice *dev,
> >                 goto resolve_services;
> >         }
> >
> > -       err =3D connect_next(dev);
> > +       err =3D connect_next(dev, !uuid);
> >         if (err < 0) {
> >                 if (err =3D=3D -EALREADY)
> >                         return dbus_message_new_method_return(msg);
> > @@ -5958,7 +5965,7 @@ void device_probe_profile(gpointer a, gpointer b)
> >         device->pending =3D g_slist_append(device->pending, service);
> >
> >         if (g_slist_length(device->pending) =3D=3D 1)
> > -               connect_next(device);
> > +               connect_next(device, true);
> >  }
> >
> >  void device_remove_profile(gpointer a, gpointer b)
> > diff --git a/src/profile.h b/src/profile.h
> > index 941dd2f54..a59beb15d 100644
> > --- a/src/profile.h
> > +++ b/src/profile.h
> > @@ -82,6 +82,12 @@ struct btd_profile {
> >                                                 struct btd_adapter *ada=
pter);
> >         void (*adapter_remove) (struct btd_profile *p,
> >                                                 struct btd_adapter *ada=
pter);
> > +
> > +       /*
> > +        * Return true if an earlier service already satisfied the requ=
est.
> > +        * Checked just before connecting, except for ConnectProfile.
> > +        */
> > +       bool (*skip_auto_connect)(struct btd_service *service);
> >  };
> >
> >  void btd_profile_foreach(void (*func)(struct btd_profile *p, void *dat=
a),
> > --
> > 2.98.0
> >
> >
>=20
>=20
> --
> Luiz Augusto von Dentz
> 
