Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798649153;
	b=zunHKpp4euk4FO1yg5u7o6NelK7oZGYz6j92k2gWHiBUKt97ATReweiEGwGGBrgeZ6MO
	 WBedU8/kiWoe2TpiEF8X31OPj2Sv2U/aSuOuEpYpu+PgDSFr6TwuvrnIlvy82d62cXS4z
	 EhKcxe2Q0HCe8lQkoPrveS0QGUStuObCnX4IVUQdRhDQyRsyjNqHb7qvrtkhHx+2yFiqf
	 AD/UG9sFBoN7/0X9pcMhOxIFh9fXMwo8vlRb1t3lPsC5jKBKfZFzf8R4RlU+h1OA5wYqa
	 0oofvTMUpdmy71sjebR5nOc5nnznIX3DDTWaEFq85PRq5hnnqMiCbGpIa0IwBxvsZJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pXu16kDhrQ0tkxJCAPXe9eh4yvPcMyWb0ShOuOSRX7I=;
	b=j4AN/BSp2B7ZUcV7UfIO1TRUxZrsCJvvV8YqLFQI6KsnxxrRHX67ZTA2iT5Q5Cqh/kG9
	 IE/AoSuZ82amYC9LXrYoumNm143CcQQ4sqV4bdQtu18AYUoVDpqIa9VrHr5D2F9I5w7Uo
	 UCYtwuy+IF4oeVzuzv0xBke9H9faUb/TpqJB//iI15w9KK6Bc9UZmRm3jLtOoS5bYcLJO
	 /e1dqierxnGehvJRppqKLE82uLAyfxuez+V5DUCKN42lgL4hbgyNayx2Zg964TgR/I1EP
	 kaJpwzNqhsMP2tLhj7g7zswTw2InDFd8eRVgzE/cyMEENtoO54Ql7s05yGA3bPX4qkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUZdbk34;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040F9606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 16:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 040F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUZdbk34
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so6622047d50.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 08:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798649152; cv=none;
        d=google.com; s=arc-20260327;
        b=qenwB8ZRdewsVJGxqbjG/waV8gUr76Aq2oayQz+ciLDv+zK+q+8RD3kLFFfB25JdSO
         k4oKXFqzf9xGW9AkK8WsILWHh9enhUkIS26A6VKAqqvxisGSWO765HqJTYbpQx0p8ufN
         3TEIUWxUgVoQtCJpMQcLSwL1WxTDG5kI0rQ8RMqyApTOFnvx05K46SoKaGHzyMZdHffw
         YPca5eCMtJ8GztG3qHrIXhZxcSZ+c/5psJfZeO9STsB3gYlOa40W84ShfTblGj8X3dcT
         jy1YIQyTO+kUsQFLmR01tuKhzj6RONnjfJAowb77KNljonBpfRMqFex4OfKckwSbetoa
         TdAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pXu16kDhrQ0tkxJCAPXe9eh4yvPcMyWb0ShOuOSRX7I=;
        fh=DKzw2spkJelnnB6SAfNR01pZE+ulGRrC25plcco7aec=;
        b=acCejrVzV0d2GGkz3+xc2nt939s9c3FaqJVQkgEbCycC5kM5nPTs8Qc+tQ/qU76o3R
         5CcnReqKBrYs5FBlFIX2VGz8GU3jrO2dDpaEcuqEL6if2U6BkWo2wbY2DUQNLmDInKil
         gxQMcbmNxv5Y9wkY7v570Sa1fmEqKKDohH89slEVWo3ClGHM/blsVOnqjqarTYQ/Xrrl
         d8LCgWqqzkPMtl+s4hAE+mzE+KBc7cVuOUkSmCqNQS9ddAMqxkJQDPTBppR+adppMfca
         6D99zq+c8XnUSIwjQ8otpaiMOiEF7tP+rqXLAIrvZvM/P7VYqKgTwFLoV6lVI+Qjbi+1
         2bAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649152; x=1799253952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pXu16kDhrQ0tkxJCAPXe9eh4yvPcMyWb0ShOuOSRX7I=;
        b=wUZdbk34eSFLrD1A99SmIUKRsnFy0vtf15uQTrRNFsyljl2WewFDzJEHn7v7Nq4Fl9
         UViROVU/jMyAWw24TpR5fjcpMjPwhnCMhPO9+17s8fLGsuuqTbiipAin+Y5p0JHr16fg
         XMqoGYoElp0Ixwi4g2DiJheU38Kp1vf2fF6Or03Xm7OyzOZ4DdZuNo1FdLpRk+rK6W4U
         dBIfD8enNknYr5jFMnOQbJX8EP8EQ/4Q3U6x7Hq0t7cLgrZfCwYnZxMfGe/RjKoEuox1
         m5JUbmymA3lTYALEIsA0vdCpud1XUDNw2I4HmFaKs06VRea37JMMPFKyHiPgSHfFEcR/
         XQxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649152; x=1799253952;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXu16kDhrQ0tkxJCAPXe9eh4yvPcMyWb0ShOuOSRX7I=;
        b=rfru2ieEFGAnKafzog83fIpLIHDocS8JRC9iXrnAHVES4IkKMh0tXu2thGEAKMpJvf
         E38WgSyZzFbY2SD1IJS3ZvsWpiaU6nq7xFKwiY4BqgXPx9ZanQpXgj61VveEuozQooQu
         a+DAvgEK+78e8keHtHUvZ1ljZRY+jXM+FYXARMSkDboqI1lOrTAV1hYC5VRqZL/xouWa
         uO5rBraGH0/C6g+x4AUQn/l/bfs7pU1i1jE0hJzyeHJbRhkvkRIjWUGOtJu0XA6M5P0h
         CH6iRri3UUSWV+tUbmSzGGjMPMVLu0eqNitFkcdMzvRZYXChEWMLqftWKazSbB7Y93+Y
         abtw==
X-Gm-Message-State: AB4q+uEUmyu0MQwvkdwWy3Uj2OtXxPulWcJneMp6vdYGaXNFkAPbTJh2
	CwouqeZnL2sBQlJeVvLCRZiCl/TZ5a43A02qFLeFR43C70K0yfoDhrnljZi8sPHh2MlnNI4obaA
	KeSKCwAo7DQrqpnNNz3qa9JcvgRqtK2Y=
X-Gm-Gg: AZFdTZfK8ok0Jdv8HoIb0uphHZeo/q8bNM2VQh5YVRxNntn7K2+c52lPJI01bcFAPnU
	l43/RSV0hhGSlW1jeawYGLraK+T3Bb+MOlLdAItynTzY1fu8AnbRU6bn+fsAr9pkpcwuZpkc9Yq
	DCZqANJrn8p8c3PHC1HdHO+GF2AsGQB1ROmfC7o9AE1hyEEyI2whWqlwLo+z7DSsDR3hLzb8ysa
	uvkEL/wlosN7p6E14dpOPPYiFoRabVQEiV4nQFO+h2jv70UOAkiO2/t0PNyLO7lJHYVOutHDpqL
	9BxwfIxNpf4hyc1wV7NaZJU02GGRhSsgA1ELxVBK1IZuTgpwoCPmN7109bE7vEhBBhRIvXJYF1p
	DR5xTvPUoZyVZpvq1giGmDTG7eHWlZsvqJU02XdCiKWYpY99O2nnwGlLF2mbGRgX+IspowBwgmQ
	RGGrQhewUaS6njC0Jb6AXqcta3ovWhzxnETRR1zX169VGvpJivkJRFYzg8ohRTpGfkA7oWCquUi
	jlJJsopukP4koVhdbCDVl8ZrjFQlyw=
X-Received: by 2002:a05:690e:4308:10b0:682:3a5:c2f8 with SMTP id
 956f58d0204a3-6820ebc1560mr4092354d50.94.1798649151909; Wed, 30 Dec 2026
 08:45:51 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <YY34FE-GAA6ctlRsvzgulObgMlqKn6XmC_kOiafSFUC2FnOpHinS6o-6fFCuJUBP4HMNiAok8ZQZFBTbsQRAGpgBZLv-LPNBwuBvthAd45E=@proton.me>
In-Reply-To: <YY34FE-GAA6ctlRsvzgulObgMlqKn6XmC_kOiafSFUC2FnOpHinS6o-6fFCuJUBP4HMNiAok8ZQZFBTbsQRAGpgBZLv-LPNBwuBvthAd45E=@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 30 Dec 2026 11:45:40 -0500
X-Gm-Features: Aa3M54oqYQkyTnBEKe2XYyAryySRHiq3cy8NI-wl0ozH9l7kFTK8_BzafBOo-_8
Message-ID: <CABBYNZLT04xVUZXGYXTbv6e2WZwHmxC6sORwujkHiqcOG4UD_A@mail.gmail.com>
Subject: Re: [PATCH BlueZ] a2dp: Fix silent playback on dual-role Bluetooth devices
To: Derya Silahtar <ddpasa@proton.me>, Pauli Virtanen <pav@iki.fi>
Cc: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Derya,

On Wed, Dec 30, 2026 at 8:50=E2=80=AFAM Derya Silahtar <ddpasa@proton.me> w=
rote:
>
> Since BlueZ 5.88, many Bluetooth audio devices connect successfully
> but produce no audible sound, despite the audio transport being active
> and media packets being transmitted normally.
>
> These devices advertise both A2DP Sink and Source roles. Configuring
> both transports simultaneously causes some devices to stop rendering
> audio or reject subsequent playback requests.
>
> This commit introduces a mechanism allowing profiles to skip redundant
> automatic connections. For A2DP, when the remote device has
> successfully connected as an Audio Sink and its Class of Device has
> the Rendering bit set and the Capturing bit clear, BlueZ skips
> automatically establishing the reverse Audio Source connection.
>
> Fixes: eda4262191ba ("audio: Fix stale AVDTP connecting state")
> Link: https://github.com/bluez/bluez/issues/2786
> Link: https://github.com/bluez/bluez/issues/3088
> Assisted-by: OpenCode:Qwen4-35B-A3B
> ---
>  profiles/audio/a2dp.c | 23 +++++++++++++++++++++++
>  src/device.c          | 21 ++++++++++++++-------
>  src/profile.h         |  6 ++++++
>  3 files changed, 43 insertions(+), 7 deletions(-)
>
> diff --git a/profiles/audio/a2dp.c b/profiles/audio/a2dp.c
> index d4d100986..58d2e11bf 100644
> --- a/profiles/audio/a2dp.c
> +++ b/profiles/audio/a2dp.c
> @@ -61,6 +61,9 @@
>
>  #define AVDTP_PSM 25
>
> +#define COD_RENDERING BIT(18)
> +#define COD_CAPTURING BIT(19)
> +
>  #define MEDIA_ENDPOINT_INTERFACE "org.bluez.MediaEndpoint1"
>
>  struct a2dp_stream {
> @@ -3681,6 +3684,25 @@ static void a2dp_sink_remove(struct btd_service *s=
ervice)
>         sink_unregister(service);
>  }
>
> +static bool skip_source_auto_connect(struct btd_service *service)
> +{
> +       struct btd_device *dev =3D btd_service_get_device(service);
> +       uint32_t class =3D btd_device_get_class(dev);
> +       struct btd_service *sink;
> +
> +       /*
> +        * Some speakers advertise both roles but stop playing when both
> +        * streams are opened. A2DP 1.4 section 5.5.1 requires a source
> +        * to set Capturing. Prefer a working sink on rendering-only peer=
s.
> +        */
> +       if (!(class & COD_RENDERING) || (class & COD_CAPTURING))
> +               return false;
> +
> +       sink =3D btd_device_get_service(dev, A2DP_SINK_UUID);
> +       return sink && btd_service_get_state(sink) =3D=3D
> +                                               BTD_SERVICE_STATE_CONNECT=
ED;
> +}
> +
>  static int a2dp_source_connect(struct btd_service *service)
>  {
>         struct btd_device *dev =3D btd_service_get_device(service);
> @@ -3867,6 +3889,7 @@ static struct btd_profile a2dp_source_profile =3D {
>         .device_remove  =3D a2dp_source_remove,
>
>         .auto_connect   =3D true,
> +       .skip_auto_connect =3D skip_source_auto_connect,
>         .connect        =3D a2dp_source_connect,
>         .disconnect     =3D a2dp_source_disconnect,
>
> diff --git a/src/device.c b/src/device.c
> index 062c99011..2f8b7ad67 100644
> --- a/src/device.c
> +++ b/src/device.c
> @@ -2417,15 +2417,22 @@ static DBusMessage *dev_disconnect(DBusConnection=
 *conn, DBusMessage *msg,
>         return NULL;
>  }
>
> -static int connect_next(struct btd_device *dev)
> +static int connect_next(struct btd_device *dev, bool auto_connect)
>  {
>         struct btd_service *service;
> +       struct btd_profile *p;
>         int err =3D -ENOENT;
>
>         while (dev->pending) {
>                 service =3D dev->pending->data;
> +               p =3D btd_service_get_profile(service);
> +
> +               if (auto_connect && p->skip_auto_connect &&
> +                                               p->skip_auto_connect(serv=
ice))
> +                       err =3D -EALREADY;
> +               else
> +                       err =3D btd_service_connect(service);

It should get to this. It should probably stop at probe since the
record doesn't set the correct bits. That said, I wonder if we need a
conflicts field, because the way AVDTP streams are established can
create confusion. Since they all use the same PSM having more than one
stream is not really specified. That is why we don't create multiple
streams when multiple codecs are supported (one for each SEP), so we
have to tear down and reconfigure.

That said I think @Pauli Virtanen have fixed something similar in the
past by ordering the profiles, so only the first match creates the
stream. I'm not sure how this reappeared with 5.88. We might want to
create a functional test to reproduce this and avoid reintroducing it
in the future.

>
> -               err =3D btd_service_connect(service);
>                 if (!err)
>                         return 0;
>
> @@ -2471,7 +2478,7 @@ static void device_profile_connected(struct btd_dev=
ice *dev,
>         if (profile !=3D btd_service_get_profile(pending))
>                 return;
>
> -       if (connect_next(dev) =3D=3D 0)
> +       if (connect_next(dev, true) =3D=3D 0)
>                 return;
>
>  done:
> @@ -2806,7 +2813,7 @@ static void device_browse_cb(struct btd_device *dev=
, int err, void *user_data)
>         /* If there are not errors with discovery proceed conecting servi=
ces */
>         if (!err) {
>                 dev->pending =3D create_pending_list(dev, NULL);
> -               connect_next(dev);
> +               connect_next(dev, true);
>         }
>  }
>
> @@ -2854,7 +2861,7 @@ int btd_device_connect_services(struct btd_device *=
dev, GSList *services)
>                 dev->pending =3D create_pending_list(dev, NULL);
>         }
>
> -       return connect_next(dev);
> +       return connect_next(dev, true);
>  }
>
>  DBusMessage *device_connect_profiles(struct btd_device *dev,
> @@ -2895,7 +2902,7 @@ DBusMessage *device_connect_profiles(struct btd_dev=
ice *dev,
>                 goto resolve_services;
>         }
>
> -       err =3D connect_next(dev);
> +       err =3D connect_next(dev, !uuid);
>         if (err < 0) {
>                 if (err =3D=3D -EALREADY)
>                         return dbus_message_new_method_return(msg);
> @@ -5958,7 +5965,7 @@ void device_probe_profile(gpointer a, gpointer b)
>         device->pending =3D g_slist_append(device->pending, service);
>
>         if (g_slist_length(device->pending) =3D=3D 1)
> -               connect_next(device);
> +               connect_next(device, true);
>  }
>
>  void device_remove_profile(gpointer a, gpointer b)
> diff --git a/src/profile.h b/src/profile.h
> index 941dd2f54..a59beb15d 100644
> --- a/src/profile.h
> +++ b/src/profile.h
> @@ -82,6 +82,12 @@ struct btd_profile {
>                                                 struct btd_adapter *adapt=
er);
>         void (*adapter_remove) (struct btd_profile *p,
>                                                 struct btd_adapter *adapt=
er);
> +
> +       /*
> +        * Return true if an earlier service already satisfied the reques=
t.
> +        * Checked just before connecting, except for ConnectProfile.
> +        */
> +       bool (*skip_auto_connect)(struct btd_service *service);
>  };
>
>  void btd_profile_foreach(void (*func)(struct btd_profile *p, void *data)=
,
> --
> 2.98.0
>
>


--=20
Luiz Augusto von Dentz
