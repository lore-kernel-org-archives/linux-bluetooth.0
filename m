Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067169;
	b=5Z8yDf2SE3ExVbC4wRKRgujxpLNMAEAZ+1THoyJetGux2izY7ok1sAEd+avISennIsY5
	 9LbI2oWAbUT1148HPRUSN53VzZjZ/RPU/Kd1+upvqvXXwkve6me94jKr4K1in4dlB/mnx
	 DWp0xxXtO9yROm3VwLLbKSTby7Ga4AYqcyGED6mClBk4BH3OTSJ3sFqpvhD6mqJZHTgxX
	 GU3mHBWwjes3agXEe3vbBt02B2LuxuvH8IQg+PeCefzMoMPwWiQycX444HS9iq1e266z1
	 83IR+KytJkCtpFrnKRjgvzsrKhFQNKS1vV1B84de014UHIUZEbGX1wkycDuIdmTVNpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6h6gpvmClOm4U1MHHsTaaQUMTf7Zh2VHgbOvwPlGVmw=;
	b=emywfVyQcJ3MZyYC9WkqLTBRmi93J+9Yog7tHHfx6SQ+MaTIvcJO7r4c8acaI2//hnhZ
	 iEZqIJAAQreAt7I6y1zw1x1SOBOumYzN9e4ZaURKwhHV3EsR0wavNdqvIvcfpitx5DwT8
	 UM2MPc+CQZ7VEnLx4vdAupPu0zIEWxd8QudW44Rk8PqcZ8AFFg5i+J9xKjCsR965tgT2b
	 +DD2RIq3UDd9K7C6JMXAWfEZaJ99WcdOfUTq6IZcJSdm4k63VWeRRcaK9OtqUDz2gbyl5
	 Ybmkp9bAYkCxmAjIZsthWzK/Cac4BrEdZ47Dw1wsS50QP55HuWG4YY8dfSEH7+x/DeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjR1XTOc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9B0606A320
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 19:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9B0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjR1XTOc
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so12773561d50.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 11:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067168; cv=none;
        d=google.com; s=arc-20260327;
        b=RwZz5t0tszfndo3cOgCrTBex+sZyXSpLL33ZaCG3Quq2n9oy7Khw7pHfVVZ54y/CZg
         73tAaWJpz5T2q8kjG7Gh5OqzNyv7zgAQ9l3adCgF/jF5jBpJB9vdeFjTsBYcfS8WTLHW
         +l8f0DPpOzwXgbQcEKUCVfVmzYw2J0EdvKyRssWzgUhEp08Kr2T1GsXQEhehUd4Vhe8z
         bk6Bphmos1R4S+aXhn7aupnubDUQkrPXEpH55jn0uFJQkF0QzyqyVNeXGs4XVhNC+qTj
         tQyBj1QRrj+eSXxLnsl/Shxi0Kx1dFwWQ8uASNRt7A3zVlbZz4qiSdNtOoCrRrDcIAI7
         nAOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6h6gpvmClOm4U1MHHsTaaQUMTf7Zh2VHgbOvwPlGVmw=;
        fh=m9RO0WSDKT527esZp4CQdu/hKdYpMcvHVlD4vhn6bcg=;
        b=lm0G6ek4qrexQWOY7j7zdneomOCbcU1dCVEpVXO4kFNoRZbeDP8DYYU+P3jUc3mMt1
         9QUSvqwOWwOEsv/8ALhcepY170xwdmpS/Oqp21IKHK9T6FAwBNUpQLjj/VlZcS5NEWS1
         Sj7F/APGE8yq7dm05rUjLUPBnW+1Gx9Pq/9Ix0AE1vYbYu1vqCU65gIN/nXLCO8RFXPu
         GPLVKGNH5YaAnI+cZ81sjLyvX09nLF89IEu7X7l8peMo24YoSBfjJ/HUvmGDbs0DTm9a
         /lY8YPSvwjywY09io4cnMiVEfV3gtY0DEk1iJpl8KQg8o3GzwPQqZYc0nI/3iMMdA2Qz
         vqWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067168; x=1796671968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6h6gpvmClOm4U1MHHsTaaQUMTf7Zh2VHgbOvwPlGVmw=;
        b=HjR1XTOcZv7qBnyK8rS+qP1YMNBoFUaai5k1ZPf3vvfsvXdekvZ/QddQ8V8AJUwI+a
         BwjZrwFQqFnTqyK7Z6j0fqZwImPXTUsC690dmHoYVyY7EPGaR7PL8f94+iF5TE5MVagC
         jncUSUOD4Sd8cuwV4hBbN2f768UQjFmqSrA7Y7qwjH5f/BPjiR4k72Pvje0k/qvA+mex
         tczKCWrc2s9rEYRrl1AcZJ8Svri950WFOrGhU6/jHVizLaQYkOpgjW9oTxs9HBZ3LKme
         fmfv+A9SMj7zGGqYiBrudPS1Yj3wsSus6LyIk/6L8d4B3giFHbG5SMALdHLK6BWE5YoF
         5/5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067168; x=1796671968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6h6gpvmClOm4U1MHHsTaaQUMTf7Zh2VHgbOvwPlGVmw=;
        b=y2kU6PnPl58xYCths5PRtcJMMY02h80HaNvWn7No+BKSsMCo2h1Z1FmL/TIPrqw6Q1
         lu23qjdTxUXS+7ERAo800zNMY/1RsofMsUJHi5umLbl+T8nApRkAiv3npTErhMnBwyMH
         CR3HXSqIVmMISlM0XNsqTNQ0gH4LcobxNQoCu8FnnxBxoQpn3uk1b9FuSZqzWNvC21nG
         EyXsUoLxEQnhkJf1UooLPc2nTY6Y/woOxVTmOl9Tl+n47/ITkdztdh5pnBg8Vb4SWLXL
         YTvIYaASscFkmckku1HY6rIEH5PNt0Qjm1171DJuAF+dX8aP/FJX0vy+u4fsMf+QxQFv
         wuEg==
X-Gm-Message-State: APuU4Z/v9K6kvw3IZEuJSw0KOd3jdzZN3vxuCGbOxmgSkWJamRhr7uEf
	rkBNnTxuqIDunISiD+TuyvpKvzTZEJVLio+SS3VEql+IgHYlqcRDp2t4mSLSZEWPmwObfK/lo2J
	+LWxIRrLZeafeTMfpUA3Dl1Ugdjx3NoQ=
X-Gm-Gg: AZFdTZetlgeeLrMP2jL3grS4dQpgnBa8OG+wnLV4iO/dbX9dpmq+zVRszpbcWv469jq
	qGooxKNHc4Acqq7p1VTiniKy+gZoARGFasSwmyau3vq1m6S1NaPivfBkH4SywL8UpxHP9kJylGr
	ty2Llg9IA4JBSQTPqsXyZzpV2jDgKxPn3rBdW+Ts+svBNApi4k6z5xgNaTdU2uAWX+fiJUFZTuV
	gzFI8tZIsdtPY/A7LC/cSMoE69fO620XpqlUxqdiaR86XXgPZFA7R7VHE6/Y+1q1RLfQhoKKgAY
	4jH67+kEi5WIYbHxI3wA+TSzINIy9k6ecmPb4r+7falaMvsXIEh4/ueZm7MxaquT+4dshdg2NxO
	tlClrGBZ+lsl2MNaMoQ6d31ChTRdCjfUAsBKHVwhH9R1l4Se5PpeOFOloe+45YCSCbKVsQ37WRs
	XU0Ce6qTlDtQp69yRuXStOsR0kqkOg2d7mvmVKw01CBcT28US4yPXnJuDQdqE=
X-Received: by 2002:a05:690e:140b:b0:67d:bdd4:e45 with SMTP id
 956f58d0204a3-67df4462c11mr14740798d50.58.1796067167919; Mon, 30 Nov 2026
 11:32:47 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130190340.201189-1-seb.witt@googlemail.com> <20261130190340.201189-3-seb.witt@googlemail.com>
In-Reply-To: <20261130190340.201189-3-seb.witt@googlemail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 14:32:35 -0500
X-Gm-Features: Aa3M54rUK-IM2yh4oi84uGXB_SaWWTsfxmu1ignkSx39dVDps9n66QODXt_xauk
Message-ID: <CABBYNZ+0HUHJV-3Jg1HTqg-KSBSbbkcuCkKVuHw40ZWfQWQ--Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] shared/hog: Accept Report Map longer than 512 octets
To: Sebastian <seb.witt@googlemail.com>
Cc: linux-bluetooth@vger.kernel.org, "Claude Opus 5.5" <noreply@anthropic.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sebastian,

On Mon, Nov 30, 2026 at 2:05=E2=80=AFPM Sebastian <seb.witt@googlemail.com>=
 wrote:
>
> Some HID over GATT devices expose a Report Map longer than 512 octets,
> such as the Inateck KB05113 keyboard with touchpad (3373:7713), which
> sends 637 octets. Since 5.88 it is truncated when read, the kernel then
> fails to parse it and no input device is created:

Sounds like a non-compliant device.

>   hid-generic 0005:3373:7713.0005: item fetching failed at offset 509/512
>   hid-generic 0005:3373:7713.0005: probe with driver hid-generic failed
>
> Other Inateck keyboards, the HP 720 keyboard and the Sanwa MA-PB521GM
> touchpad, with Report Maps of 612 to 902 octets, are reported to fail
> the same way.
>
> This is a regression: commit 952c08ff50c5 ("hog-lib: Don't restrict
> Report MAP size") made hog-lib read Report Maps of any size, since other
> operating systems don't enforce the limit and many devices exceed it.
> Since commit 96f1201f5ac2 ("input/hog: Use shared/hog") the Report Map
> is read with bt_gatt_client_read_value, which truncates to
> BT_ATT_MAX_VALUE_LEN.

Yeah that used to be acceptable because it used the legacy GATT
library. The new one attempts to enforce the limit since it may be
subject to qualification. While this might be fine to keep it HoG only
the problem is if the BT-SIG decides at any point that HoG
qualification itself must check that the size doesn't surpass 512
octets, then this will start to fail and we will be back to having to
disallow this.

The HoG spec even has the following line:

'Multiple service instances of the HID Service may be supported to
allow implementers to define composite HID Devices whose combined
functions require more than 512 octets of data to describe.'
https://www.bluetooth.com/specifications/specs/html/?src=3Dhogp_v1-2_177740=
5843/HOGP_v1.2/out/en/index-en.html

The problem is that no HoG test spec enforces this; only the GATT test
spec has a 512-byte limit. Now the question is whether to report them
as non-compliant or just keep working around and pray nobody files a
complaint about these devices? If someone pursues qualification, they
might test that we don't read past 512 bytes on HoG attributes which
will backfire on us if we apply these changes.

> Read it with bt_gatt_client_read_long_value_max_len up to 4096 octets,
> the size of HID descriptor UHID_CREATE2 accepts, which makes the
> keyboard and touchpad work again.
>
> Fixes: 96f1201f5ac2 ("input/hog: Use shared/hog")
> Fixes: https://github.com/bluez/bluez/issues/2814
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> ---
>  src/shared/hog.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
>
> diff --git a/src/shared/hog.c b/src/shared/hog.c
> index e62423fa4..be57399f7 100644
> --- a/src/shared/hog.c
> +++ b/src/shared/hog.c
> @@ -56,6 +56,12 @@
>  #define HOG_PROTO_MODE_BOOT    0
>  #define HOG_PROTO_MODE_REPORT  1
>
> +/* Some peripherals expose a Report Map longer than the 512 octets an
> + * attribute value may have (Core v5.4, Vol 3, Part F, Section 3.2.9).
> + * Accept up to the size of HID descriptor UHID_CREATE2 can take.
> + */
> +#define HOG_REPORT_MAP_MAX_LEN 4096
> +
>  #define HOG_INFO_FLAG_SCI_SUPPORTED    0x04
>  #define HOG_INFO_FLAG_SCI_LOW_POWER    0x08
>
> @@ -151,7 +157,8 @@ static void db_value_cb(struct gatt_db_attribute *att=
r, int err,
>   * The requests are cancelled by cancelling all the requests of the clie=
nt,
>   * which is a clone owned by hog, once detached.
>   */
> -static void read_char(struct bt_hog *hog, uint16_t handle, bool cache,
> +static void read_char_max_len(struct bt_hog *hog, uint16_t handle,
> +                               bool cache, uint16_t max_len,
>                                 bt_gatt_client_read_callback_t func, void=
 *data)
>  {
>         if (cache) {
> @@ -169,11 +176,18 @@ static void read_char(struct bt_hog *hog, uint16_t =
handle, bool cache,
>                 }
>         }
>
> -       if (!bt_gatt_client_read_value(hog->client, handle, func, data,
> -                                                               NULL))
> +       if (!bt_gatt_client_read_long_value_max_len(hog->client, handle, =
0,
> +                                               max_len, func, data, NULL=
))
>                 DBG(hog, "Could not read handle 0x%04x", handle);
>  }
>
> +static void read_char(struct bt_hog *hog, uint16_t handle, bool cache,
> +                               bt_gatt_client_read_callback_t func, void=
 *data)
> +{
> +       read_char_max_len(hog, handle, cache, BT_ATT_MAX_VALUE_LEN, func,
> +                                                                       d=
ata);
> +}
> +
>  /* Cache a static value in the gatt_db, see read_char */
>  static void cache_value(struct bt_hog *hog, uint16_t handle,
>                                 const uint8_t *value, uint16_t length)
> @@ -1103,7 +1117,9 @@ static void foreach_hog_chrc(struct gatt_db_attribu=
te *attr, void *user_data)
>                  * handled by reading it with Read Blob, unless cached.
>                  */
>                 hog->report_map_handle =3D value_handle;
> -               read_char(hog, value_handle, true, report_map_read_cb, ho=
g);
> +               read_char_max_len(hog, value_handle, true,
> +                                       HOG_REPORT_MAP_MAX_LEN,
> +                                       report_map_read_cb, hog);
>
>                 gatt_db_service_foreach_desc(attr, foreach_hog_external, =
hog);
>                 return;
> --
> 2.56.1
>
>


--=20
Luiz Augusto von Dentz
