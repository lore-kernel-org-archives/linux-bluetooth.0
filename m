Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.161
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642561;
	b=3dx5U8rdYRPxWdpZS05RVyGRv5CJqy5BGzLUMkhkQGRSXuyWyA74shqgt79yO0iPf7KP
	 adSuKN6sPv5+cSP3Rkq1QZxkFjzinbKAq8HJ962QQbJ6vQr9uuKf1IfgUGV/dJsFiIBZO
	 9RiTOY72pjQLEts8r75VsaGTrwAJLWJr4NeSyaet0ACSp+lem9vRzwVRAJzKRrbRfXtZl
	 ocypzrtkwC7ByR0iSrREUyQzB18D4PIlTm9G/pnMBqXxL5dtKCRANMwE/hMqXnflEAZot
	 7YVS9vjXP8Ej2PKbkPMBL3EIMVefcfj/r9LbQQaF1/6fwG7QvyPS8LEbD+JjqF3DTmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642561;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=CmNcmbOrPPiDjmc44DqFPitpG4dD+T70kE/vOTM0pxE=;
	b=DzP15x7P7h+0MOO93cEYAAKOhdWKPOm8U+MzWpfsYQOc4h4valQYnSlwcunWfuGADWZX
	 2z1UndfDYHbCgNTlk4VhcygmMFwPJkqBy0jnTD0OWt2DftfXT1kbEaqRqSxQaEeT01cRJ
	 //kWRlPFkUVl4etDpCnw6jxBuwLt12w+PfN5jrzhkPPufAwo78X7xOcDtYFhLPoyZAzMU
	 7d+yMa79AevFoHHnsukfGulv/7krMXDAJ98pfi3x2XbKNNXvYo8WyRnFIuWjNX21In/pZ
	 HE/u0NjlljFApeOUVES81TFSUZ+stwVYSbNZoESCUsrDypHIDBRMoRUCQq9ruFP5KVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=passmail.com;
	spf=pass smtp.mailfrom=passmail.com;
	dkim=pass header.d=passmail.com header.i=@passmail.com header.a=rsa-sha256 header.s=dkim header.b=L2xip2VL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.161
Received: from mail-200161.simplelogin.co (mail-200161.simplelogin.co [176.119.200.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA57606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 01:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=passmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=passmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=passmail.com header.i=@passmail.com header.a=rsa-sha256 header.s=dkim header.b=L2xip2VL
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797642559;
	cv=none; b=dWNHf9DZgVfQVq7TEaEGvg+9s2PjPY6MEMcb7QKa2az49T9yJsCAh8BudkPx+o0c2ZVHJUEtflOw7JuYolJRwUQ+mp5To8XoXSylvYi/2+JM+LiCylTt1ed9f5/OE+9ngeaXH3fhCYcb32BWV1wn8COOFQNYUU85+aZZyal3ZTr2Qdmxmte2JvKTiW2EA616/eDyTCMtXOCnGBvNPSsqwRIBeKzY+W/nyDkXPJ2QPn4v4vWSEX7Wj4MURlmXSHTsFA4il+6Z37FTUAiUpwDeQWTSV7duTYMUUFziXcZgmDKNKiob+FCIEh15jd9AN7mtFUp454MhmbG/njIny6CnXA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797642559; c=relaxed/simple;
	bh=ycA2nM6BS3AagTPP1H7VfjtRltMcC2II1M1UVhxTI+A=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=NIr/uZl6SK7fGmt4xyjzvdBiJV1yQ2Dp00WNH/gONpG0xex6N+hlN2/63k++6l8Ey7sNLl67ufhxf+dIMKqAgiyoumh6MIUlPyuMYqF+fdA46pJ0wDb83BSJFdkBz3iqHcowdN9fyjSZwjbSXv1yps2VIyJcVfYRToO9lqRqh5ttPf+gMTq0QGWAMTM3o1dFdVCbdzLoJRWEfrNYJTrnZyWLjrORpNpwYf2XEffBMztKlc4ugqRQSdTNRB6mfJ7xxbfO5Ki2xttvckaU8P6V3lFXEj9Xk+hxeLVkNEi5VoEkUYjVTrezGUZ5dIk4MzFB0oS5RkexCVG77fqZYv/mEA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=passmail.com;
	s=dkim; t=1797642559;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CmNcmbOrPPiDjmc44DqFPitpG4dD+T70kE/vOTM0pxE=;
	b=L2xip2VL8wVQng1urgx3Ac/jwRG49ozlohMyDEZmZI5nQSjCKmYuB/v4HSQr9seQoxGAbY
	EgFh99yTzAI7kWqP19wNRheVZa8nNY9qI/EOgjXrfS1w4G57ISALUUcSnUeA3mwuujtrJd
	1c21/Z9Y9jeUQVG4y6v/TgjQLyJ3NHs=
Date: Sat, 19 Dec 2026 01:09:10 +0000
Subject: Re: [PATCH BlueZ 3/3] device: Skip client features on broken devices
In-Reply-To: 
 <CABBYNZKDo6NiujwQ=Va=xEeZO4fGPh_2hthRuVQchG12hCGvgQ@mail.gmail.com>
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
From: lk.gzpc0@passmail.com
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Message-ID: <179764255896.8.361877166271248259.1874610731@passmail.com>
References: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
 <20261218-client-features-v1-v1-3-0d4348f4151c@passmail.com>
 <CABBYNZKDo6NiujwQ=Va=xEeZO4fGPh_2hthRuVQchG12hCGvgQ@mail.gmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1874610731
X-SimpleLogin-Want-Signing: yes

Hi Luiz,

> We need to check if these attributes are not LE-specific, though,
> because they should never be written when connected over BR/EDR.

I checked the GATT ICS (GATT.ICS.p21) and they don't seem to be
LE-specific. Table 3 has "Client Supported Features Characteristic"
(item 25) and "Enabling Robust Caching" (item 25a) as optional for the
client, with no condition on the transport. Exchange MTU and Signed
Write in the same table do depend on "GATT Client over LE".

Since it is optional for the client, I think we can still skip the
write over BR/EDR. From reading the code, the effects would be:

- EATT is not affected, as we only connect it using the LE address type.
- The server won't send Database Out Of Sync errors unless robust
  caching was already enabled over LE. Service Changed is still
  registered and the Database Hash is still read when connecting.
- The server shouldn't send Multiple Handle Value Notifications, so it
  would use normal notifications instead.

> Don't think I like this idea, not old it is hard to maintain within
> the source code but it may also not age well since these device may
> receive updates that fix their behavior

Sure, makes sense. I have reported the issue to Sony and have the aim to ge=
t a firmware fix. I can drop the list and the new function, and for v2 just=
 return early from write_client_features() when the link type is
BT_ATT_BREDR. The write over LE would not change.

Would that be a better approach?

Thanks,
Samuel

On Saturday, 19 December 2026 at 01:49, Luiz Augusto von Dentz <luiz.dentz@=
gmail.com> wrote:

> Hi Samuel,
>=20
> On Fri, Dec 18, 2026 at 6:55=E2=80=AFAM Samuel Herdman via B4 Relay
> <devnull+lk.gzpc0.passmail.com@kernel.org> wrote:
> >
> > From: Samuel Herdman <lk.gzpc0@passmail.com>
> >
> > Some audio devices open an ATT channel over BR/EDR when they reconnect
> > and stop responding once Client Supported Features is written on it. No
> > Write Response is sent, AVDTP Discover times out and the link is lost
> > to the supervision timeout, so there is no audio:
> >
> >   < ACL Data TX: Handle 50 flags 0x00 dlen 8
> >         Channel: 67 len 4 [PSM 31 mode Basic (0x00)] {chan 2}
> >         ATT: Write Request (0x12) len 3
> >           Handle: 0x0017
> >             Data[1]: 05
> >   < ACL Data TX: Handle 50 flags 0x00 dlen 6
> >         Channel: 66 len 2 [PSM 25 mode Basic (0x00)] {chan 1}
> >         AVDTP: Discover (0x01) Command (0x00) type 0x00 label 15 nosp 0
> >   =3D bluetoothd: cancel_request() Discover: Connection timed out (110)
> >   > HCI Event: Disconnect Complete (0x05) plen 4
> >           Reason: Connection Timeout (0x08)
> >
> > This happens with the Sony ULT FIELD 1 and, as reported in the first
> > link, the Marshall Motif II A.N.C.
> >
> > Skip the write for these devices when connected over BR/EDR.
>=20
> We need to check if these attributes are not LE-specific, though,
> because they should never be written when connected over BR/EDR.
>=20
> > Link: https://github.com/bluez/bluez/issues/2800
> > Link: https://github.com/bluez/bluez/issues/1092
> > Fixes: 55b0d66add69 ("shared/gatt-client: Write Client Features")
> > Assisted-by: Claude:claude-opus-5-5
> > ---
> >  src/device.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 45 insertions(+)
> >
> > diff --git a/src/device.c b/src/device.c
> > index 2d385ed04..be3553226 100644
> > --- a/src/device.c
> > +++ b/src/device.c
> > @@ -6501,6 +6501,46 @@ static void gatt_debug(const char *str, void *us=
er_data)
> >         DBG_IDX(0xffff, "%s", str);
> >  }
> >
> > +/* Devices that stop responding, until the link is lost, when Client S=
upported
> > + * Features is written over BR/EDR.
> > + */
> > +static const struct {
> > +       uint16_t source;
> > +       uint16_t vendor;
> > +       uint16_t product;
> > +       const char *name;
> > +} no_client_features[] =3D {
> > +       /* Sony ULT FIELD 1, PnP ID from SDP */
> > +       { 0x0001, 0x054c, 0x0f20 },
> > +       /* Sony ULT FIELD 1, PnP ID from Device Information Service whi=
ch is not
> > +        * specific to it so match the name as well.
> > +        */
> > +       { 0x0002, 0x1915, 0xeeee, "ULT FIELD 1" },
> > +       /* Marshall Motif II A.N.C. */
> > +       { 0x0001, 0x0094, 0x0004 },
> > +};
>=20
> Don't think I like this idea, not old it is hard to maintain within
> the source code but it may also not age well since these device may
> receive updates that fix their behavior but since we hardcode them in
> code we will never be able to detect if they no longer need to be in
> this list.
>=20
> > +static bool device_skip_client_features(struct btd_device *device)
> > +{
> > +       size_t i;
> > +
> > +       if (bt_att_get_link_type(device->att) !=3D BT_ATT_BREDR)
> > +               return false;
> > +
> > +       for (i =3D 0; i < G_N_ELEMENTS(no_client_features); i++) {
> > +               if (device->vendor_src !=3D no_client_features[i].sourc=
e ||
> > +                       device->vendor !=3D no_client_features[i].vendo=
r ||
> > +                       device->product !=3D no_client_features[i].prod=
uct)
> > +                       continue;
> > +
> > +               if (!no_client_features[i].name ||
> > +                       strstr(device->name, no_client_features[i].name=
))
> > +                       return true;
> > +       }
> > +
> > +       return false;
> > +}
> > +
> >  static void gatt_client_init(struct btd_device *device)
> >  {
> >         uint8_t features;
> > @@ -6536,6 +6576,11 @@ static void gatt_client_init(struct btd_device *=
device)
> >
> >         bt_gatt_client_set_debug(device->client, gatt_debug, NULL, NULL=
);
> >
> > +       if (device_skip_client_features(device)) {
> > +               DBG("Skipping Client Supported Features");
> > +               bt_gatt_client_skip_features(device->client);
> > +       }
> > +
> >         /*
> >          * If we have cache, notify existing service about the new conn=
ection
> >          * so they can react to notifications while discovering service=
s
> >
> > --
> > 2.54.0
> >
> >
> >
>=20
>=20
> --
> Luiz Augusto von Dentz
>=20
> 

