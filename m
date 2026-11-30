Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064678;
	b=vC7EHWqoky3qyCuSIDQ/vfbrRm5RjrfiezkQtE9uhqSgAO1XceBj+BkGJ74uNQYDUMaD
	 0kOJULoLDlxv4ydJuSiSzOVW7CwSLxXwFfC/Dr/3CWDyB4W7AVu3d3AlP/2fCJZVnGbzF
	 01rcJ2GUXkU1Nw0Qkw9JK/M6wt7wcGvYci6/S/uiiVOb6Y8oN6of/fntVF4vusREZaZ4z
	 POBwGElZFpNKstbUwPTroP7o+n07dant6i4fMxx8okz+N3hFSYp+TvFYedVxvOeqXnFYg
	 anPHyzIjxrUlNEs0ScEE440jKBwemixD4d/xw3OYr4NOJjN91QEbovURwsYWSaXHaRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lwzLDnJms/7ZW1y8lp76o0M4htumOaNQW/F5gZ52fH4=;
	b=4PclHPxlL332qiurmNkGD8s4JBqppbT7DawjnHTboLynH1tUU7O215OwZ2LtsCaA/x9p
	 AZGqZuYxA8C3hJPZIwksW3XmT8GmTKMBKo4WeXW2Zxsu9VB0zko9V+y7NogSOEa3bMvYH
	 X6nKfzT7tyq2NfiwNlPdYhY6E0ae0fDaJ7rKlxPVkF/umTNIbxkihmjD5UUrYOCU91l2L
	 2TKVZ3b6HW54l+AOKNyEAFyiYFU610lM5ncQzPmpaimmoiGzA3QhRDjJTAu7JUilUyccw
	 eSEgBoE0ohZlRQLkzh9cpjNEPs7YIs0VKiv4HyqazG8LTkdWxOxLmC06PkvicFMFExg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQjkAqeN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A3B606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 18:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A3B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQjkAqeN
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67be9601f31so9287824d50.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064677; cv=none;
        d=google.com; s=arc-20260327;
        b=jQ2CrPo2/RHG/RjO3930h3tx5TJz7WsEptdnSz3ll6Fa54u3Fux62feMK3CC74+RBV
         IeF8rWRsArZ7J6D79XYzVxL1NDXRResHOVXKnZkoZzWYAArJAoHNLQmmCfd42dgn9IH/
         ShzE6zszC9ITXLiS1ght9vY/HrquBFZmlxzdXRaLvo2heqHqlyMoeCYtYfDfpI2Fc/Q7
         z89ne4EyQ1sfldJ0zaY3+Ifd6bvcijulX5Wo9WrkPqcGaEd2846fgspv0VmgXgFeGI/K
         iU7AGgwc1p+3/HmkfPrvdrTE0b4YXETy/UTAI7EieVJCYBnMqlTgyuI4lBNvtj42gaVL
         2EtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lwzLDnJms/7ZW1y8lp76o0M4htumOaNQW/F5gZ52fH4=;
        fh=kOW8a5BJ8AmT8OlFy/ASRw3I/wJRlj4M7ycUBgnv14I=;
        b=m2ZdlOYJPrUNpxwzAYt11B/9WYRaQwhGnkyZorrEV8RC/9F21xuyczmdUbtg/mJcpO
         5JuFVeObnrhE6cal/WKms6ZC8iwotGHeY84mAgm7hvjIHeLYkGQOUFoosKYlXYSeZ9SP
         EEZ7BmNSvC16YPck6uLgLI9VFmL43L7uFJDmyfZTu+uJ0yk9okGOrg49CRZysEPzSqFi
         sdw8ZhpBETiWpQ7QcVqBpOXuPJpkE+kx48knqjfOzGl4wEKx8lrA7Ygsn5OJq6h0SKFb
         HGw4AkjzFKJQJ63ob6nNIwgi1oNGsDTJSofpXpYvplqELfRt0C/MY2UDJHNSSqRn9Ed5
         cpLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796064677; x=1796669477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lwzLDnJms/7ZW1y8lp76o0M4htumOaNQW/F5gZ52fH4=;
        b=RQjkAqeNDGLZSPuUpAIVKsKYr6RoeUy83E/AtEh6hSAT97nsm6JTYkF3Dq9sCZSSYE
         lv04typKCPfTkmpKcspXVTbN1kSC9uqcnEZdUzZzPedacsKWX+LhgDm4hcQZmz7/skQv
         7L2dwkWzS+nwTuk8OcPsr+My5OKGwGwCl+nXsKiiaeAdbia6JBHLPp2h+aEQX4wrkJA8
         Z0UMxxNz2u4G7Bh8Bvryre6NzbwVV7C31XTqXVW9ZQkMwBrJC0/sdgbL613wvjyl68zC
         Wz7qOBnVUZp/RgG7QtHhe+V9eJTO1vCFp9SO8UTh4wh5Da75wkivehA2DSZ6SoAuldJ4
         lfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064677; x=1796669477;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lwzLDnJms/7ZW1y8lp76o0M4htumOaNQW/F5gZ52fH4=;
        b=1w1SNyXmVfZ3JwBCu/klMNPrUO3K/XdpR7ki7f/OpBzAtsiLCL1P1BMqgAepHzT9rH
         u5ssyWT0A9DWUUIKb36du5f4kEISYu+eEGVbUJXOTdSMdPP+Q1xIYTIAYl4A7Eq11GMu
         gnAAEgX/rfjgDtRCKh9cvJQpUrdf5KNevKPcGUV3rm98GJqWvNP/eY2CR4zdnCG2v05j
         4RZcD9WF60RDpbXdHEid+Pku3633jBOWBGxxyC1jz4U5nyA3X9caGS9AvKA4dMw0WuA0
         mMkAgvtc3hoQcpgYR9A2wTMhPmC/ncJxQSSJae+M9i0g/R1nZJjHfVJBMjxV7ZjkYHN4
         Wm6g==
X-Gm-Message-State: APuU4Z/R8UrsEmgJPuBfvh+s77ost0DdGCOop7OR4iYftyyORCaCUhSn
	LM976uDekGC+8r9NEnOF4tjil8zFROJDTQoeUooKnZzQNKF6IGPVTo1/9YWeckyeqJxCqaD7lZn
	vdYL5eQGPqlBrtVRORWhEc5E/KHbM5f9iJej1kjU=
X-Gm-Gg: AZFdTZe69MvZPQKZVLS7cgA9hI/MPd4shoeUej95rAEewMzASAxXxuvD4AChQRo9unH
	jAiT2VO8AFuFOaW4nAFd8fO5CQJYGJe13kS430PzfSTtkXK3RB6cCdHf05hkIwiS5llMv3rf3aT
	LAHC3viCRZgmNc+ds6ysx8X/3VI2uzAlKyZ8E8e/NQfRKAnmvdVcrpBNK9OaSLXxKZb6rwUIGVk
	WNFA+qe2pzKWDQ5yU62mqOLbVwurDYCsVKIqOlZeI7IbcG1E4rpIw+BJPKlaZ+0GVZzyGb/exc9
	5gnnTCL9KzE8hoxdJcwTBpY9KcsZnCtlO9m8g57Y8hfDoksDnuwhqgFlNqnvgvDbzY5rslmIQMU
	8Xg4yPm4SvUEplD21fuG41fVtddpMUUpvt1XhgWIKKRrHDa0JpbOQFoshufLytfJ5MKMZUmXpaM
	IxE8+mF1GK6n9nblQDU1jcIryXXeJ0WwRvwB4vT2DPaC62/aOKSXBMB6psjmUzryTrRwvOAfoYH
	ql6/Zrg
X-Received: by 2002:a05:690e:13c6:b0:67b:fce3:45e8 with SMTP id
 956f58d0204a3-67df44e1036mr12251442d50.94.1796064677074; Mon, 30 Nov 2026
 10:51:17 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130073318.152100-1-mjg59@srcf.ucam.org>
In-Reply-To: <20261130073318.152100-1-mjg59@srcf.ucam.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 13:51:05 -0500
X-Gm-Features: Aa3M54qBa9oZ8DFvu9ec0hCEFg0rutbkLPq0y6mMj47jRUc5PDXUrXAfphoKumM
Message-ID: <CABBYNZKXeYuhfLs2+1+J5Le3GW5ET2De0UUCUq-jYnC7FhS+JA@mail.gmail.com>
Subject: Re: [PATCH] shared/gatt-client: Do not assume single descriptor is CCC
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matthew,

On Mon, Nov 30, 2026 at 2:34=E2=80=AFAM Matthew Garrett <mjg59@srcf.ucam.or=
g> wrote:
>
> 3.3.1.1 of the spec notes that notify and indicate properties require
> that a CCC descriptor must be present, which implies that if a
> characteristic only has a single descriptor it must be a CCC.
> e8b9e6e33087 implements this logic, and assigns the descriptor to the
> characteristic's CCC role.
>
> Unfortunately, reality disagrees. We already handle notification
> characteristics that lack a CCC - we allow notifications to be enabled
> and assume that something else will happen to enable them, and then
> deliver them. But because of e8b9e6e33087, if a notification
> characteristic has a single descriptor following it, we will assume that
> it's a CCC and so will assume that we can write to it in order to enable
> notifications, and will error out if we can't.
>
> The GE Cync bulbs that I have here have make use of the Telink BLE mesh
> protocol. They provide a service with the following characteristics:
>
>   Service 00010203-0405-0607-0809-0a0b0c0d1910 (handle 0x0010)
>     Characteristic 00010203-0405-0607-0809-0a0b0c0d1911
>       decl 0x0011, value 0x0012, props 0x1e (read/write-no-resp/write/not=
ify)
>       Descriptor 0x0013: 0x2901 (User Description), value "Status"
>     Characteristic 00010203-0405-0607-0809-0a0b0c0d1912
>       decl 0x0014, value 0x0015, props 0x0e (read/write-no-resp/write)
>       Descriptor 0x0016: 0x2901 (User Description), value "Command"
>     Characteristic 00010203-0405-0607-0809-0a0b0c0d1913
>       decl 0x0017, value 0x0018, props 0x06 (read/write-no-resp)
>       Descriptor 0x0019: 0x2901 (User Description), value "OTA"
>     Characteristic 00010203-0405-0607-0809-0a0b0c0d1914
>       decl 0x001a, value 0x001b, props 0x0e (read/write-no-resp/write)
>       Descriptor 0x001c: 0x2901 (User Description), value "Pair"
>
> Note that ...1911 has notify support, but the following descriptor is
> User Description rather than CCC. e8b9e6e33087 means we assume that it's
> a CCC anyway, and as a result attempting to enable notifications results
> in a write to 0x13 which is read-only and gets an error and we're all
> sad. We do not get any notifications today, or any other day. What the
> hardware actually expects is that we write 0x01 to 0x0012, at which
> point notifications are enabled, but if we've already errored out on
> notification enabled then they'll never be delivered even if the
> hardware is sending them.
>
> This patch reverts most of e8b9e6e33087 and adds additional test cases
> that correspond to the behaviour seen in this device, and now I get
> notifications.

So rather than reporting the device as non-compliant we prefer to work
around its lack of a CCC? I think they just got away with it during
qualification because 00010203-0405-0607-0809-0a0b0c0d1911 is a vendor
specific UUID which might skip attribute validation. In that case, I'd
skip the CCC auto-detection only for vendor-specific UUIDs, where the
vendor may get 'creative' regarding how their attributes behave. For
BT-SIG UUIDs, however, pretty much every service requires things like
service discovery to come up exactly as mandated in the specs.

> Fixes: e8b9e6e33087 ("shared/gatt-client: Automatically add CCC when disc=
overing")
> ---
>  src/shared/gatt-client.c | 19 -------------------
>  unit/test-gatt.c         | 31 ++++++++++++++++++++++++++++++-
>  2 files changed, 30 insertions(+), 20 deletions(-)
>
> diff --git a/src/shared/gatt-client.c b/src/shared/gatt-client.c
> index 31982bd29..6b177ebc0 100644
> --- a/src/shared/gatt-client.c
> +++ b/src/shared/gatt-client.c
> @@ -787,25 +787,6 @@ static bool discover_descs(struct discovery_op *op, =
bool *discovering)
>
>                 desc_start =3D chrc_data->value_handle + 1;
>
> -               if (desc_start =3D=3D chrc_data->end_handle &&
> -                       (chrc_data->properties & BT_GATT_CHRC_PROP_NOTIFY=
 ||
> -                        chrc_data->properties & BT_GATT_CHRC_PROP_INDICA=
TE)) {
> -                       bt_uuid_t ccc_uuid;
> -
> -                       /* If there is only one descriptor that must be t=
he CCC
> -                        * in case either notify or indicate are supporte=
d.
> -                        */
> -                       bt_uuid16_create(&ccc_uuid,
> -                                       GATT_CLIENT_CHARAC_CFG_UUID);
> -                       attr =3D gatt_db_insert_descriptor(client->db, de=
sc_start,
> -                                                       &ccc_uuid, 0, NUL=
L,
> -                                                       NULL, NULL);
> -                       if (attr) {
> -                               free(chrc_data);
> -                               continue;
> -                       }
> -               }
> -
>                 /* Check if the start range is within characteristic rang=
e */
>                 if (desc_start > chrc_data->end_handle) {
>                         free(chrc_data);
> diff --git a/unit/test-gatt.c b/unit/test-gatt.c
> index 3a35ccbc1..e25991639 100644
> --- a/unit/test-gatt.c
> +++ b/unit/test-gatt.c
> @@ -321,7 +321,9 @@ struct context {
>                 raw_pdu(0x09, 0x07, 0x02, 0x00, props, 0x03, 0x00, 0x05,\
>                                 0x2a),                                  \
>                 raw_pdu(0x08, 0x03, 0x00, 0x04, 0x00, 0x03, 0x28),      \
> -               raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a)
> +               raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a),                  \
> +               raw_pdu(0x04, 0x04, 0x00, 0x04, 0x00),                  \
> +               raw_pdu(0x05, 0x01, 0x04, 0x00, 0x02, 0x29)
>
>  #define SERVER_MTU_EXCHANGE_PDU raw_pdu(0x02, 0x17, 0x00)
>
> @@ -3922,6 +3924,33 @@ int main(int argc, char *argv[])
>                         raw_pdu(),
>                         raw_pdu(0x1B, 0x03, 0x00, 0x01, 0x02, 0x03));
>
> +       /*
> +        * Characteristic declaring Notify with a single non-CCC descript=
or
> +        * (0x2901 User Description): descriptor discovery must not assum=
e
> +        * 0x2902, and notification registration must succeed without wri=
ting
> +        * to the non-CCC descriptor.
> +        */
> +       define_test_client("/robustness/notify-single-non-ccc-desc",
> +                       test_client, NULL, &test_notification_1,
> +                       CLIENT_INIT_PDUS,
> +                       raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, 0x00, 0x28)=
,
> +                       raw_pdu(0x11, 0x06, 0x01, 0x00, 0x04, 0x00, 0x10,=
 0x19),
> +                       raw_pdu(0x10, 0x05, 0x00, 0xff, 0xff, 0x00, 0x28)=
,
> +                       raw_pdu(0x01, 0x10, 0x05, 0x00, 0x0a),
> +                       raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, 0x01, 0x28)=
,
> +                       raw_pdu(0x01, 0x10, 0x01, 0x00, 0x0a),
> +                       raw_pdu(0x08, 0x01, 0x00, 0x04, 0x00, 0x02, 0x28)=
,
> +                       raw_pdu(0x01, 0x08, 0x01, 0x00, 0x0a),
> +                       raw_pdu(0x08, 0x01, 0x00, 0x04, 0x00, 0x03, 0x28)=
,
> +                       raw_pdu(0x09, 0x07, 0x02, 0x00, 0x10, 0x03, 0x00,=
 0x11,
> +                                       0x19),
> +                       raw_pdu(0x08, 0x03, 0x00, 0x04, 0x00, 0x03, 0x28)=
,
> +                       raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a),
> +                       raw_pdu(0x04, 0x04, 0x00, 0x04, 0x00),
> +                       raw_pdu(0x05, 0x01, 0x04, 0x00, 0x01, 0x29),
> +                       raw_pdu(),
> +                       raw_pdu(0x1B, 0x03, 0x00, 0x01, 0x02, 0x03));
> +
>         /* Service Changed with Indicate: indications are enabled */
>         define_test_client("/robustness/svc-chngd-indicate", test_client,
>                         NULL, &test_svc_chngd_register_1,
> --
> 2.55.0
>
>


--=20
Luiz Augusto von Dentz
