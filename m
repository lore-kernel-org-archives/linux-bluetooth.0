Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605359;
	b=C0EhzWj++lmwbQHsuTSDbqvcfP5s7lOsWy0RPjuTdtpgLl53D3pzWAQrmCgGSu94OaPW
	 fkkpW6W4bspeRtuFVWN9B4C11tIgPlZQs9pF7QCqOfFAR97s5X4qM7UbcdFVb0Cqc3fgR
	 anbQ62VUc1ZS0ceclUowGqNsMTDMj1tCNlbB8poTAl3P5UkbAd29/xYTniAzZ9ZhvH5kx
	 Rz16TOZTt9XAwuCcZwT4yO/WfqeiVEp0U8Ioe1JfwANAqFO4BUSTqWG6jOkzz1TjuMtW2
	 cX7Ey+XPN9yLe02jytnfYbFqONryu9xwOm3XD0Y/fs0peVGthSS5VCL+RByVllw1yww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iJp/mnNIywCPkwniBawaZ1rlQHed38Q/tqPh6QxpNCo=;
	b=OVYEWeYOyrEZccBo6ZDNDjPoMHD4nblpX00cGWGfxEJ5mSyd5KLLO+mpuCEstgSsJiTv
	 i8KtuGn998/m/AU2xgEsp8TOgTlSTmQ/afbZ4mRTnR0+UUzd0DCm1fQtBuSyR8PE8pNfQ
	 uEwXpa6MWD3HiSnBSkH45yuP7pcaTMEdJ0dwvRRE5V6iItciZEQbpEcgs/UvrwNesKoT/
	 +7i+AwOAG9PvPH1Av2b0XTHS1QIKi5SV+YO1jRJchxbHxqHrTQhqT5QTK2xON1Wc96U4c
	 wS+OgkghL9OrXGqz44NvDxtFEtBYxymZWOt4Os2kXwoe0X+FEd0jg9vFUsNoxW9nWpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1XBXV4q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2998A606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 14:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2998A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1XBXV4q
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680b0717952so2001904d50.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 06:49:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797605358; cv=none;
        d=google.com; s=arc-20260327;
        b=Htfq9QSUUV1TtICxJjcIzNxBxEhuI/YbL8T6ld2Xlgt6GWR4iLswpRKj6D0O4qA/rS
         6zZO3uNYwkYvN4VC0KpDUJ/T9k+xNlquhX6fI49CRuQq3jrSFUuupq8qV7nOGSmvIysT
         uSp0EqkQeK3J4w+IBY7K7NK97BTuxAO0vFtwb/hsDVjtsEatYh0+/HymEklN/W1vrHUN
         k38+PiUnoRXy3/orNHkDcXhWg6B6c4IfYzYs0npfohiqW++vCVBnGiOgKE+/MGHgpLX+
         kNR96bk5PfhU9L1pbg2Yx28M8q+WH1EyxarnvhGa7d7kHWM2FggSrJ/ttUrwpnWy1lvk
         f+Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iJp/mnNIywCPkwniBawaZ1rlQHed38Q/tqPh6QxpNCo=;
        fh=ehjA++3E9OSMftY2bBD5Uaas/7rO0JvJ+McLJ0F9KcY=;
        b=TUkAYmoBUrKG2V7sWSr7hiUb4Hu217B8W54b95InFdalyrDV3WMdvH7keJHevrbCjN
         eJvgvnKLIfoCPup5whLdX89pVO4pPPcw9Ux9bQy5nnz3WzaSGNerAU/lIjJC2SxlsRAV
         GlwealWddU+lTo9UfKiGsyh2GXxGMXnI0wOd0JO7BBpiT3Get4xGbEweqiJBIGQnAfu3
         L0+iQT4xFAa2OcwlJKRqN+KOqX+Hdzk20SRHNXEjuzVufU/O4QxAjeUWO+PcENBq363H
         U85cGYnga/9cTT0UxucfdrHYkQbKxDahWLMG0XoG4RiRytzrvwYz2kLxDNyJ7I+n6ubQ
         RhCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605358; x=1798210158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iJp/mnNIywCPkwniBawaZ1rlQHed38Q/tqPh6QxpNCo=;
        b=S1XBXV4qU2r/5rrgX9UjcxTfsFcf4GY9S7axPPeUjOrwTCfK/royjODIf6c0yM5pLh
         Heun1Tsd+ViMaWK/cA2DiyBd4+taDzNi0KNaqN1YF8tf5EEsg9gdaP1RHJlCQtoFZA46
         UjHgJlfZapsSST39B3siqQvuLCSv91/3fplF1rY3jyplQ/oD0cE/wDBapxdoBeLPC44k
         cBZSKdwLsE0NGDhfO77FMD3ByJx3EV3ADaqpkf041EWYBJPdAWYmh4TiTTNox4xciHZK
         xrnqDzIJwfWLVM4lh2yEngtuNPDCBd6eJAa0o0LtINpAzNrY5/TdfupUwb1fvPa6+fzf
         iV7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605358; x=1798210158;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJp/mnNIywCPkwniBawaZ1rlQHed38Q/tqPh6QxpNCo=;
        b=GV/vQCyLUUYdnv7/ncmbJHPR67I6Ap8/CBFKANc2oRatsC2tvRIwI1nwwDhNXR4rey
         bdFssDlOQMdOhfK3SK9keW/86pocvGt9jat3DbIY3jDsAWS9bi03vR0gul+6ZZYLZKew
         uYrga9LVDjI00OOG7mNetSf/ctbVDzn0yYm0oSaoMd6BZQpBYkcvNQ0M+pKCAtpQylrt
         9juvdcezjKYaxbE3V77cOflI6wqjf8RDHO/luzyxZEenDzG4Yy1WOznxEQEqDkBEmaWt
         U8R/GBkGfQxYz4B1E98OfPkcvdIFkdOxibXEcoP0SHLyAPcnNUfFKNonGfNz1QPc9VA5
         MJ3Q==
X-Gm-Message-State: AB4q+uHeTPEtEFnJ3Z4yh/FP3U9dQqi5qSyjsnXoOF5aVWaxDQAuOR4G
	jaUp+6iZj9u3d/UhFYezY1ALWBtGtxCuZCacI6idjPGGVjwbce1avPTlwgvvnyQ+c3+UI0OjKIo
	0w6yE+o9CDmmkc96cec+g2ZK71FlUc2HZMk8e
X-Gm-Gg: AZFdTZeU4DwF+8rbNr7HjBXXjTM372cVVAA4YTulek/5991o4+4/RALWQ72BwEoQgL3
	1vVeLhI7RE75Zyk8diMOoFvi3qR6vX0HTDmReRHl19khQU1Tu4W2FJY+14oqJJJDmh6XC6z0lWU
	qrKdAwFqqsTMesxR2VSVfoeBcKTfF0FQgGSUqESrz7drpWR1w7UCBltr0u0gGYVxwyeZtWmlKvd
	QiWBjwEppwTh/a+LTLLhiKBRr4+XPzMpX3IviyVoRLgMvJlOteEKUP3jahizF5mhGd6RtnQYLAn
	zj7XJ20omK3lf2/c22eBETg0TBFKMY5WdiicsKSrHa1vWbtbUmvBp5bdOw1sy9M1BP1g21cwOeP
	8Q3enWd8XYcmQF1++f4rfVoC8DxIMYVcj68GNRwgObsIezZtTsnH3p3u5haPGdAznx/oAtoM+YO
	qqIo7Q3X+BlKEpWCxSAbs5xs2bFT26ZLuEZzKiM+pv5G7cS/3U2FZmKUe6uMhq8roSepomimv33
	kC0GRPG
X-Received: by 2002:a05:690e:148e:b0:680:b59b:6742 with SMTP id
 956f58d0204a3-680cf5489e0mr868522d50.22.1797605358110; Fri, 18 Dec 2026
 06:49:18 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com> <20261218-client-features-v1-v1-3-0d4348f4151c@passmail.com>
In-Reply-To: <20261218-client-features-v1-v1-3-0d4348f4151c@passmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 18 Dec 2026 09:49:06 -0500
X-Gm-Features: Aa3M54q5HXtITAreEJ-geH9zXu4XtuMz3uI10aNvs5wWKV9M9KSVM_mnlrD3zlc
Message-ID: <CABBYNZKDo6NiujwQ=Va=xEeZO4fGPh_2hthRuVQchG12hCGvgQ@mail.gmail.com>
Subject: Re: [PATCH BlueZ 3/3] device: Skip client features on broken devices
To: lk.gzpc0@passmail.com
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Samuel,

On Fri, Dec 18, 2026 at 6:55=E2=80=AFAM Samuel Herdman via B4 Relay
<devnull+lk.gzpc0.passmail.com@kernel.org> wrote:
>
> From: Samuel Herdman <lk.gzpc0@passmail.com>
>
> Some audio devices open an ATT channel over BR/EDR when they reconnect
> and stop responding once Client Supported Features is written on it. No
> Write Response is sent, AVDTP Discover times out and the link is lost
> to the supervision timeout, so there is no audio:
>
>   < ACL Data TX: Handle 50 flags 0x00 dlen 8
>         Channel: 67 len 4 [PSM 31 mode Basic (0x00)] {chan 2}
>         ATT: Write Request (0x12) len 3
>           Handle: 0x0017
>             Data[1]: 05
>   < ACL Data TX: Handle 50 flags 0x00 dlen 6
>         Channel: 66 len 2 [PSM 25 mode Basic (0x00)] {chan 1}
>         AVDTP: Discover (0x01) Command (0x00) type 0x00 label 15 nosp 0
>   =3D bluetoothd: cancel_request() Discover: Connection timed out (110)
>   > HCI Event: Disconnect Complete (0x05) plen 4
>           Reason: Connection Timeout (0x08)
>
> This happens with the Sony ULT FIELD 1 and, as reported in the first
> link, the Marshall Motif II A.N.C.
>
> Skip the write for these devices when connected over BR/EDR.

We need to check if these attributes are not LE-specific, though,
because they should never be written when connected over BR/EDR.

> Link: https://github.com/bluez/bluez/issues/2800
> Link: https://github.com/bluez/bluez/issues/1092
> Fixes: 55b0d66add69 ("shared/gatt-client: Write Client Features")
> Assisted-by: Claude:claude-opus-5-5
> ---
>  src/device.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 45 insertions(+)
>
> diff --git a/src/device.c b/src/device.c
> index 2d385ed04..be3553226 100644
> --- a/src/device.c
> +++ b/src/device.c
> @@ -6501,6 +6501,46 @@ static void gatt_debug(const char *str, void *user=
_data)
>         DBG_IDX(0xffff, "%s", str);
>  }
>
> +/* Devices that stop responding, until the link is lost, when Client Sup=
ported
> + * Features is written over BR/EDR.
> + */
> +static const struct {
> +       uint16_t source;
> +       uint16_t vendor;
> +       uint16_t product;
> +       const char *name;
> +} no_client_features[] =3D {
> +       /* Sony ULT FIELD 1, PnP ID from SDP */
> +       { 0x0001, 0x054c, 0x0f20 },
> +       /* Sony ULT FIELD 1, PnP ID from Device Information Service which=
 is not
> +        * specific to it so match the name as well.
> +        */
> +       { 0x0002, 0x1915, 0xeeee, "ULT FIELD 1" },
> +       /* Marshall Motif II A.N.C. */
> +       { 0x0001, 0x0094, 0x0004 },
> +};

Don't think I like this idea, not old it is hard to maintain within
the source code but it may also not age well since these device may
receive updates that fix their behavior but since we hardcode them in
code we will never be able to detect if they no longer need to be in
this list.

> +static bool device_skip_client_features(struct btd_device *device)
> +{
> +       size_t i;
> +
> +       if (bt_att_get_link_type(device->att) !=3D BT_ATT_BREDR)
> +               return false;
> +
> +       for (i =3D 0; i < G_N_ELEMENTS(no_client_features); i++) {
> +               if (device->vendor_src !=3D no_client_features[i].source =
||
> +                       device->vendor !=3D no_client_features[i].vendor =
||
> +                       device->product !=3D no_client_features[i].produc=
t)
> +                       continue;
> +
> +               if (!no_client_features[i].name ||
> +                       strstr(device->name, no_client_features[i].name))
> +                       return true;
> +       }
> +
> +       return false;
> +}
> +
>  static void gatt_client_init(struct btd_device *device)
>  {
>         uint8_t features;
> @@ -6536,6 +6576,11 @@ static void gatt_client_init(struct btd_device *de=
vice)
>
>         bt_gatt_client_set_debug(device->client, gatt_debug, NULL, NULL);
>
> +       if (device_skip_client_features(device)) {
> +               DBG("Skipping Client Supported Features");
> +               bt_gatt_client_skip_features(device->client);
> +       }
> +
>         /*
>          * If we have cache, notify existing service about the new connec=
tion
>          * so they can react to notifications while discovering services
>
> --
> 2.54.0
>
>
>


--=20
Luiz Augusto von Dentz
