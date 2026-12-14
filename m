Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286158;
	b=zWeecFAWCMJBnA6dHONkePZSfXDOWp6sNH7U33Ibc2PVrotH12HKvJyAje9zvjrdDxT/
	 dn8NtbwkL3+MQyxP0yhssVnEk1+m9Ie/SCF5JEpJtLnhgtxXFTV/w2vUuYt93lqZlD+6k
	 /YuBAe0lbaKvFZz2rxht3Fc3YuleH6Us5cuOLJHbHq9m/3qHhwhztUA9H4GOeVwvJsT0v
	 oFp74PKNabUURllho47gdIOkc1UDjyQ/ukfn8UwU12CC0r+xkIEzyZEpbFE+ZHrsZAZ1n
	 my/bko1U0PipcJNq+FIFA/8aZnnpeBrfpz06yBt7iMI5WTwowpPT0pwcz1tQgoRRQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=CgKHhGOgsYJnB4OwGcmqUXj33v0t1sZpxsGWe3SJKDo=;
	b=URpj6tVGt0EteCTZVhfv8lEg5JJUq5l/ITxgJ8MknueaTHxop7MPP3A+eGhDzha4wHar
	 7hkdzfm2R3pU/h7hyKnfZ4K8CWzAhsU8EESsXUvXYDz+QlJvJlO0M9NPlHsBWKUPG5mZQ
	 +6GOML7+SoBD+TVVyJr3dJPM4tSZ1l02aNRA58id+WYtBSxeagMfhyKhnurapJe3auF95
	 C2OXgmu7v8yyGONCD6pzoS7XKJh9s2tCcb1ST6JVm7QYjXRVPo3K46DO7m3PRxj6O5DKi
	 /vZ6ADzad+HFv41/nhuCYJLSabiK4vYD6f5gutvCiqoRUaffmZ7c+ooSqDfE+MRO8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdfSwJFb;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8B9606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 22:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdfSwJFb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so937145e9.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 14:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797286157; x=1797890957; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CgKHhGOgsYJnB4OwGcmqUXj33v0t1sZpxsGWe3SJKDo=;
        b=cdfSwJFbTDMtgOlpJG59FEE0PvUPkBuFPeHqfXrPy5o/MX4cUIZMYexVFAl71mJ62l
         eyUotxg9PP0WN92Kd6w4BM2oWZolVG59XcMEbSVvvSHXhUd6gmJ0bQZ6Nu2hhbqdBQGS
         uvAs6c0BcnnVxaiIQLP39GIhFGoNnWUgZkdb9fTl30YO0SXTT1CLG9fj+AOX78kd1yNz
         3qntJt/1I/e2Wqt04V9EbOyF8Q78E7xMCzFHtbV9v57a7lCjf4hPmFVmedANW52iFtoe
         Sc7+2e7gN9hGDA4HO5mHlcL3XV8SQR644ZrpU2ZoTqWRVoX9JZyANAGPiYBUDi+H1EB+
         eHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286157; x=1797890957;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgKHhGOgsYJnB4OwGcmqUXj33v0t1sZpxsGWe3SJKDo=;
        b=1ZLA67whklPWQiscAk4PYuh1bwXb/6QjP8xeNztt4mi56r1pp45lF3ZzMXyEjhOhPA
         T7gE+cZB0xX5ar2kS5kdtDSfGZHaByV0E9CBVan7jNoH2zxanNJkQQRIVsSi3LswfDc0
         P8OmxLPXWT9zSBvoIJy+A9TxIRW7fMNRVPMNVritMECE5wMz3ARDTB0vvK+gV3X4Iy5k
         chHtoBLUjVF1QVS/IBEfCpfJ2WRcU2n5yq60uD1Orau/SLVRADvRwmYwpCdUa6vT5jYU
         nkhCCu8oVZJy+DwW8I9f+Ls+5RSTZiEJ8cVApvLzymO3xo2AJfKmPJBF/cDK7tP0cB2T
         5MrA==
X-Gm-Message-State: APuU4Z9bWlZKs+9JkZhCSWEoOiDF59iCgyvYYyCeTwfXYZGP/n66pgx/
	2IpCuJBmOMInK+IAQOVR24VCLd91chutKygT6LtcURoxB2rQxfU2YUHR
X-Gm-Gg: AZFdTZdfgj71eOsSbszuQ2c0ymgzdKjcU4BVXZ79JE/fUI75uLsJ3gDHGBWeAE9BO6U
	jQEN92bDdRTuYKFcZMH3capAaP7JPeQw1GW31biAsYT5lw6OJ1/egtOWAtEmucXJMU/KtR5xrU2
	uCBwb976/brugEENsNXpupBeiPlI2sDBu0RQDOxQ0dq1D3wrcDorYTy6awWE8lW4G0qaEA/oJus
	VdIWjJ67XELg1VMd730hvZU/uVMFdvmv+sn3raF3YyBowkUq3fQsf2vezKO818N5lQdmu8sNsYK
	tFXQDasxerA+6OPu0SUwnnyGOL31rya84TS3A4T/DZf1OyzSJ2vRTYOHIdSqSFzAP0fwxXLEBX9
	9o+B+1CFVOhSkdZ4p/6Fs2RPcnonBhWwJMY93PPxTZqHIYAV7m8F6xqpi9ijTBeEodBvY8cYsTI
	5O+TTH8dAxSBHke409SUD0LCPIkI16bBKI0ShsAXikmlsX2Hu6Z5E2hhejf3ADeA6QYJUXYkx9y
	eX0DqaR9Cw1KiU1IS9WViki/qBSsJQ+9hRmHicfEQ/RZkUAMozjkOFB6iqU7xBB20qBVqa94pw+
	99xpuBb6cN3MpM7gqNAGtNQhnGXBXfcmG7n4qdXd9O/4p2Hemc2DXDvk5/bM4Q5ZpFb6Ta3xk+C
	WLjc1Y5vsHIS+1jEfirY1gmn/LxRFdL0NbjrAue4Pj7DF2g==
X-Received: by 2002:a05:600c:540e:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bd8c100b2amr1189565e9.1.1797286156569;
        Mon, 14 Dec 2026 14:09:16 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm28876655e9.11.2026.12.14.14.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:09:16 -0800 (PST)
Message-ID: <e81716d8e7eac87eaec8d06d4a31aff586b7678d.camel@gmail.com>
Subject: Re: [RFC PATCH BlueZ v2 2/2] profiles/audio: Request LE 2M PHY when
 ASHA attaches
From: Andrea Mastellone <artu72@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Kyle Pepper
	 <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org
Date: Mon, 14 Dec 2026 23:09:15 +0100
In-Reply-To: <CABBYNZJ6TwZ_b-coZF1v1YAydF3ECnpGxw_nzfjOAeTwB+F0zQ@mail.gmail.com>
References: <20261211062837.22768-1-cochcoder@proton.me>
	 <cover.1797037665.git.cochcoder@proton.me>
	 <8d9189b77a33ba6c0f5554979bb497c262312bcb.1797037665.git.cochcoder@proton.me>
	 <CABBYNZJ6TwZ_b-coZF1v1YAydF3ECnpGxw_nzfjOAeTwB+F0zQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Luiz, Kyle,

I have data for the LE Set Default PHY question: the same device
(Nucleus 8) on two controllers.

Intel AX210, Linux 7.3.8: at power on the kernel sends LE Set Default
PHY with All PHYs 0x00 and TX/RX 0x07 (1M, 2M, Coded), status 0. In
4 of 4 power cycles the link then moved to 2M by itself 0.87 to
0.94 s after the connection. The first LE Set PHY from the host came
5.8 s after the connection at the earliest. So this controller acts
on the default.

MediaTek, from the btmon log Kyle shared on 9 December: there is no
PHY Update Complete on any link before the host sends LE Set PHY. The
first two links were still on 1M after 11 and 7.7 s, although the
Nucleus 8 reports LE 2M in its features. After LE Set PHY, every link
that did not time out moved to 2M. The log starts after the adapter
was powered on, so it does not show LE Set Default PHY or its status.
Kyle, could you run btmon across a bluetoothctl power off/on to check
that?

If the command succeeds there too, then I think the default is only a
preference, and it is up to the controller whether to start the PHY
update itself. In that case your idea of requesting 2M automatically
when both sides support it would fix this for all profiles, and ASHA
would need no request of its own, including the one on the CoC that
is already in master (9659adb68).

For ASHA the timing matters. The Nucleus 8 drops the link when it is
still on 1M with audio running: on the MediaTek at the connection
update of the stream start, and on my AX210 as soon as audio started
when I restricted the link to 1M. So the request would have to go out
early, for example once the remote features have been read.

It also looks safe for devices without 2M: on the Nucleus 7, LE Set
PHY with only 2M completed within 4 ms with status 0 and 1M/1M.

If one of you writes a kernel patch, I can test it on my pair for
regressions. Kyle's MediaTek is the one that would show the fix.

Thanks,

Andrea


On Mon, 2026-12-14 at 09:55 -0500, Luiz Augusto von Dentz wrote:
> Hi Kyle,
>=20
> On Fri, Dec 11, 2026 at 10:51=E2=80=AFPM Kyle Pepper <cochcoder@proton.me=
>
> wrote:
> >=20
> > Request LE 2M in both directions on the ATT socket at ASHA attach
> > so
> > the controller can start PHY negotiation before the audio CoC
> > opens.
> >=20
> > A cached reconnect can attach before GATT is ready. If the first
> > ATT
> > request fails, retry at GATT readiness while the audio CoC is
> > closed.
> > Keep the existing CoC request when ATT could not submit the
> > preference.
> >=20
> > PHY negotiation is asynchronous. Leave START timing unchanged.
> >=20
> > Assisted-by: Codex:gpt-6.2-sol
> > ---
> > =C2=A0profiles/audio/asha.c | 50 ++++++++++++++++++++++++++++++++------=
-
> > ----
> > =C2=A01 file changed, 38 insertions(+), 12 deletions(-)
> >=20
> > diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
> > index 8a118e3aa..0d8c81d3d 100644
> > --- a/profiles/audio/asha.c
> > +++ b/profiles/audio/asha.c
> > @@ -66,6 +66,7 @@ struct bt_asha_device {
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int resume_id;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int gatt_ready_id;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 bool att_phy_requested;
> > =C2=A0};
> >=20
> > =C2=A0static void asha_request_interval(struct bt_asha_device *dev)
> > @@ -77,14 +78,36 @@ static void asha_request_interval(struct
> > bt_asha_device *dev)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x006=
4 /* 1s timeout */);
> > =C2=A0}
> >=20
> > +static bool asha_request_att_phy(struct bt_asha_device *dev)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct bt_att *att =3D bt_gatt_cl=
ient_get_att(dev->asha-
> > >client);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t phys =3D BT_PHY_LE_2M_TX=
 | BT_PHY_LE_2M_RX;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int fd =3D bt_att_get_fd(att);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (fd < 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return false;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (setsockopt(fd, SOL_BLUETOOTH,=
 BT_PHY, &phys,
> > sizeof(phys)) < 0) {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 DBG("Could not request LE 2M on ATT: %s",
> > strerror(errno));
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return false;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return true;
> > +}
> > +
> > =C2=A0static void asha_gatt_ready(bool success, uint8_t att_ecode, void
> > *user_data)
> > =C2=A0{
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct bt_asha_device *dev =
=3D user_data;
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dev->gatt_ready_id =3D 0;
> >=20
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (success)
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 asha_request_interval(dev);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!success)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!dev->att_phy_requested && !d=
ev->io)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 dev->att_phy_requested =3D asha_request_att_phy(dev);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asha_request_interval(dev);
> > =C2=A0}
> >=20
> > =C2=A0static void asha_cancel_gatt_ready(struct bt_asha_device *dev)
> > @@ -138,8 +161,6 @@ static void connect_cb(GIOChannel *io, GError
> > *err, gpointer user_data)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct connect_data *conn_da=
ta =3D user_data;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct bt_asha_device *asha_=
dev =3D conn_data->asha_dev;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 GError *gerr =3D NULL;
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t phys;
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int fd;
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err) {
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 error("%s", err->message);
> > @@ -157,14 +178,17 @@ static void connect_cb(GIOChannel *io, GError
> > *err, gpointer user_data)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 g_error_free(gerr);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> >=20
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Allow LE 2M with LE 1M fa=
llback. Older kernels may lack
> > BT_PHY.
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 phys =3D BT_PHY_LE_1M_TX | BT_PHY=
_LE_1M_RX |
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 BT_PHY_LE_2=
M_TX | BT_PHY_LE_2M_RX;
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fd =3D g_io_channel_unix_get_fd(i=
o);
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (setsockopt(fd, SOL_BLUETOOTH,=
 BT_PHY, &phys,
> > sizeof(phys)) < 0)
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 DBG("Could not set LE 2M PHY preference: %s",
> > strerror(errno));
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Fall back to the CoC if ATT di=
d not accept the request.
> > */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!asha_dev->att_phy_requested)=
 {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 int fd =3D g_io_channel_unix_get_fd(io);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 uint32_t phys =3D BT_PHY_LE_1M_TX | BT_PHY_LE_1M_RX |
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > sizeof(phys)) < 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 DBG("Could =
not set CoC PHY preference: %s",
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > strerror(errno));
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>=20
> It makes no difference which socket you apply, the BT_PHY is ACL wide
> so it affects all channels using it, that said perhaps we should
> automatically requests 2M if supported so this tells me that
> something
> is either broken with the likes of HCI_OP_LE_SET_DEFAULT_PHY send by
> the kernel or the controller simply doesn't honour it thus you have
> to
> request it again via HCI_OP_LE_SET_PHY? Also this doesn't force 2M
> since you are enabling 1M as well the HCI_EV_LE_PHY_UPDATE_COMPLETE
> may come back with only 1M, and btw I think we would like to have HDT
> enabled and I don't think a profile has any bussiness doing the
> request manually like this, like I said this applies to ACL so all
> profiles are affected.
>=20
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asha_dev->io =3D io;
> >=20
> > @@ -529,6 +553,8 @@ static int asha_source_accept(struct
> > btd_service *service)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 return -1;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> >=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asha_dev->att_phy_requested =3D
> > asha_request_att_phy(asha_dev);
> > +
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Cached services can be ac=
cepted before discovery
> > finishes. */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 client =3D asha_dev->asha->c=
lient;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (bt_gatt_client_is_ready(=
client))
> > --
> > 2.56.1
> >=20
> >=20
>=20
