Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067612;
	b=LR3TpcoRVSh867c/5zBTWqQq9QLOAlfabPko2TFR9Gaxz8I60ISEzfvm3a3VeEuOHbnN
	 bNbHpYtOMsTYefPq9aQidPc3bDoaWoQap4obDZ1Dy8qlqlURYegf5+jORXPy/MhlNgSrC
	 RBSVmGZOGK1BACoQ+YimGDWEuDVdSLFARk1ZFECO0SnIZ9V/+S6l80G3EHMxLtvzkybv0
	 l7M2TmCWTnF+1CE+3eJQ7u12dGw/l+pjpFzmMnk7JI5Xd9DqbThzDtjJ2PSc3vc1v2/T+
	 1cudx20jPmTfIL79TRK80zoo7NutUgw++p7l6hSHLSJ8GbTigFdBIN24S+oC9k97kzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xetp511GrsNvqgQIuhUfFSBiCTi4oryqu2NWGb2Wh0Y=;
	b=UUgssdOvj9+VR/mxg3CrgdtLLqJF6EpOKqxNzzzpzMb10zAC29Ak5yU/6BWqdrzA7QiB
	 foZcNkbDnhcE1qZ7uFUy1lxmP1fPELhhd/016nqm4Bt1WBq5iFrlA2qlpU6wNq6+fy7Qe
	 AxFklLoL+dHRLtQ1V/saWV01HGaIGNkaJ0cndze+wVbJjDSIkPdXYLdS+m3Qeo3T3aAva
	 W8wB7CN00dtKIrE+uqeMBSd0w7SRyd0ZCBLKwXjoslaUu/LAyQXxDs6Cuh6kHLaMEF4Cb
	 gyYt4TsSdZe/X8IWeem2YflH1vKLbj/aGm+Tvg1f87nNRmkGAHdtZROtpA40bUG0rDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjXCmn2L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDD6606A320
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 19:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDD6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjXCmn2L
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so12782637d50.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 11:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067611; cv=none;
        d=google.com; s=arc-20260327;
        b=Z+tNqxzJshZbI3ZoTc9f2Q8Iul1sB5sdxAhF+Kiu7u39W0KMdnsviG/DXwtw7w+srg
         zzUtboavOYvYbMz2HQmU3fWd4lrT4gYckY3QlsH2Xlt3CIEZqOND8eQwuVNHbknKX24C
         Qab4F2/ImeEPgw+0cylgnXaKI7he9Airsph2Lm+jfDmgNDWQF3G0+iRlE8DJC7ymqcRD
         6ozeCF7kAba1u5f8Zxln5bx2+/R10tr/qeMPbqeNRmj/U2nsKxXdlcJxWW6Ndua3lM7+
         jb2xWZyCppwG7GlnyRL6OO6xdZFTNOuGdcAyqoO2FeSKsQiW+wWpvo2od4QHgzaxGlLP
         MqVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xetp511GrsNvqgQIuhUfFSBiCTi4oryqu2NWGb2Wh0Y=;
        fh=m9RO0WSDKT527esZp4CQdu/hKdYpMcvHVlD4vhn6bcg=;
        b=dzNJDlQ02laDm/4NRJ6CGdXN4RDcttPC9oBBA4aytR+T1nMs9e4jkfYvDfX3J8f+0y
         H3H39g951qATsnnD8gzl4GiFcGfMcq/51mPJzDEEzThdlzqz/uBabwWoBw4ifZam/94d
         SovnxmJf2WbdFGKq6//iDbvuDg8dWv7BSXtXDkXIA8eylfo7oAEqFQ4Swy3KZWnPV1Ky
         rEIVMqKYxxRdhba1oBZtZSL696qV8LuSlG976lYORmDfecN254wpJk9gC1zwHnCgC61R
         rbpnfBvXFgKO6XKZQTcjCsR6EIX912JQdw9X+n53vLy2I88Ljn1jSyMNiWYAWBptguGN
         4SXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067611; x=1796672411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xetp511GrsNvqgQIuhUfFSBiCTi4oryqu2NWGb2Wh0Y=;
        b=DjXCmn2LK/byofJWzKDe1MNTMjAB/niV4TPR2pH19ykSKgDBaYLIOppJIPkixrsiCA
         RIe0XB/x9O5FIN/gaiKGce96q9H5pY/k7SRjmzsAp6I3+5BPQsJIVeiaijwNanbREKXi
         b8soejz1N13xkljOrwXkdmG8AHn9ZBgwtxpi2RW3D6FFSibsei2aFOqJikkh8XJa2teI
         WaPkIF4CjzQ5PuSupWQTy352SV9uCsGkhHTpc/j3L87CkMtRlMmCXXadrnwYkLcXMU+U
         kXiui6Ml1NgbIdNN3c0Ny2c4OCEgfSM2gP02VxhibBUKQ0hP3FcO8ueD3EOLOwsp96qI
         SQfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067611; x=1796672411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xetp511GrsNvqgQIuhUfFSBiCTi4oryqu2NWGb2Wh0Y=;
        b=TPhBaUQacgSSnMqJ5II7Rwj0lhBYqPwRi+3eu1sNlBVfmDsg7XJ7seet8c9n9Y+KwQ
         mXSUQ3J10Bu4UwoCdV/Yekn1HwPDjFs/wibQlpCfFIfPDmc4K7ebaDc0BDd4aLnN+QjT
         3wPYxJliIOBNxKvjaHCpxn9j885D0R9Rr2e731VfsgHJCPYnlg+bMj1m586KN12cNs8J
         W0Tm8HL6QCKmcKiS0iDG6XNcaCSqSkMkpaeyKXjqkYtuVfsoHHrIWzZ2IowDttYzE7YM
         ClxzvXQvi3jZJWX/TRAaE58J9n6aqx0eB1NxRug8zQKB5n4A/3B4ihQoRtAyOa+oUzdX
         9VTQ==
X-Gm-Message-State: APuU4Z/IETWWuBXidqH3KTH3Ouh2HTcqQGInftJrhDRAOudREXBIbXDL
	p5OhKqnqKPqalaxmknO4UkVJr028Q67IXjimQTr0ZETd+AZvzfGwiS7+veo3wuXET3dYth5/e6S
	P4fDWGRjBdy4C8uUW2AsIG154YnQNcog=
X-Gm-Gg: AZFdTZdnItAaIOpQkwTCOK1HUQT55IJBAMx3GjHHJ6Vr4yL9qNlzK/QG+QbJpVQu3eZ
	xGWYCaWHnhWzRsq5vsbgm9bpY1veK8fihEvxb3UmExDRpACbnuEel7MjEs2fW5ylC7T1bV98Csn
	BccpCp2WnqyRK1Gpp6Z+H5+OROY4iAqq41nsQRwOOA6wARso1UN9Qo3mK/GpMncXYofo2U7Wqty
	nk8PYlmUseFe6P5rY7D1cJ6CLQgRjpc91v5+ru/zIu25pgk6BHy83CeWACdujI1S92n/QQzMhTA
	wGNCCgfPR+wxQ7peIW+Jh63WgYvXLLf5ZiIedJl+8kSPjo7XvC10M2UM1d/F0qXRfEBOuBamoK5
	uR1B/GW+CmpTX77eREMwEltMZhz3qZfGweT3QFH8TFjeBgkwqsj2q2xBRQB+4k+8SLXrCPRTr08
	te2Zas9xCK68aTlalLjSMZkFnpxkjqPNvz+huz3Vk01kIPuhAyviBZ3A9NXYDTitdLe/eiMl6Ob
	ssDDRiJ
X-Received: by 2002:a05:690e:440f:b0:679:b5ef:a0e4 with SMTP id
 956f58d0204a3-67df44ff8cemr7992240d50.100.1796067610625; Mon, 30 Nov 2026
 11:40:10 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130192521.246374-1-seb.witt@googlemail.com> <20261130192521.246374-2-seb.witt@googlemail.com>
In-Reply-To: <20261130192521.246374-2-seb.witt@googlemail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 14:39:57 -0500
X-Gm-Features: Aa3M54p1HFjh2FS00IQJuDW9Tj1aJVuWI96ALvBJQnud5kzEouDMVxgPgO_vyEo
Message-ID: <CABBYNZJ9+RQy2zLshp8oPSahrarhHE0RDv=9V_fO4EuSH53KQw@mail.gmail.com>
Subject: Re: [PATCH 1/2] shared/hog: Read the PnP ID before creating the uHID device
To: Sebastian <seb.witt@googlemail.com>
Cc: linux-bluetooth@vger.kernel.org, "Claude Opus 5.5" <noreply@anthropic.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sebastian,

On Mon, Nov 30, 2026 at 2:25=E2=80=AFPM Sebastian <seb.witt@googlemail.com>=
 wrote:
>
> Since commit 96f1201f5ac2 ("input/hog: Use shared/hog") the vendor,
> product and version of the uHID device are the ones of the btd_device
> when the connection is accepted. On the first connection after pairing
> they are not known yet, as the deviceinfo plugin reads the PnP ID
> concurrently, so the uHID device is created with 0000:0000 and the
> kernel drivers and quirks matching the device don't apply until it
> reconnects:
>
>   hid-multitouch 0005:0000:0000.001C: input,hidraw1: BLUETOOTH HID v0.00
>
> hog-lib used to read the PnP ID itself before creating the uHID device,
> so read it again, if the Device Information Service has one, along with
> the other characteristics the uHID device is created after.
>
> Fixes: 96f1201f5ac2 ("input/hog: Use shared/hog")
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> ---
>  src/shared/hog.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 76 insertions(+)
>
> diff --git a/src/shared/hog.c b/src/shared/hog.c
> index e62423fa4..ed89b3960 100644
> --- a/src/shared/hog.c
> +++ b/src/shared/hog.c
> @@ -61,6 +61,10 @@
>
>  #define HID_INFO_SIZE                  4
>
> +#define DIS_UUID16             0x180A
> +#define DIS_PNP_ID_UUID                0x2A50
> +#define PNP_ID_SIZE            7
> +
>  struct bt_hog {
>         int                     ref_count;
>         char                    *name;
> @@ -78,6 +82,7 @@ struct bt_hog {
>         uint16_t                bcdhid;
>         uint8_t                 bcountrycode;
>         uint16_t                info_handle;
> +       uint16_t                pnp_id_handle;
>         uint16_t                proto_mode_handle;
>         uint16_t                cp_handle;
>         uint8_t                 flags;
> @@ -1335,6 +1340,74 @@ void bt_hog_set_ids(struct bt_hog *hog, uint16_t v=
endor, uint16_t product,
>                 bt_hog_set_ids(entry->data, vendor, product, version);
>  }
>
> +static void pnp_id_read_cb(bool success, uint8_t att_ecode,
> +                                       const uint8_t *value, uint16_t le=
ngth,
> +                                       void *user_data)
> +{
> +       struct bt_hog *hog =3D user_data;
> +       struct iovec iov =3D { (void *)value, length };
> +       uint8_t source;
> +
> +       if (!success) {
> +               DBG(hog, "PnP ID read failed: 0x%02x", att_ecode);
> +               return;
> +       }
> +
> +       if (length < PNP_ID_SIZE) {
> +               DBG(hog, "Malformed PnP ID: length %u", length);
> +               return;
> +       }
> +
> +       cache_value(hog, hog->pnp_id_handle, value, length);
> +
> +       if (!util_iov_pull_u8(&iov, &source) ||
> +                       !util_iov_pull_le16(&iov, &hog->vendor) ||
> +                       !util_iov_pull_le16(&iov, &hog->product) ||
> +                       !util_iov_pull_le16(&iov, &hog->version))
> +               return;
> +
> +       DBG(hog, "source: 0x%02X vendor: 0x%04X product: 0x%04X "
> +                       "version: 0x%04X", source, hog->vendor, hog->prod=
uct,
> +                       hog->version);
> +}
> +
> +static void foreach_dis_chrc(struct gatt_db_attribute *attr, void *user_=
data)
> +{
> +       struct bt_hog *hog =3D user_data;
> +       bt_uuid_t uuid, pnp_id_uuid;
> +       uint16_t value_handle;
> +
> +       gatt_db_attribute_get_char_data(attr, NULL, &value_handle, NULL,
> +                                       NULL, &uuid);
> +
> +       bt_uuid16_create(&pnp_id_uuid, DIS_PNP_ID_UUID);
> +       if (!bt_uuid_cmp(&pnp_id_uuid, &uuid))
> +               hog->pnp_id_handle =3D value_handle;
> +}
> +
> +static void foreach_dis_service(struct gatt_db_attribute *attr,
> +                                                       void *user_data)
> +{
> +       gatt_db_service_foreach_char(attr, foreach_dis_chrc, user_data);
> +}
> +
> +/* Read the PnP ID of the Device Information Service, if any, so the uHI=
D
> + * device is created with the vendor, product and version of the device
> + * even on the first connection, when they are not known yet.
> + */
> +static void read_pnp_id(struct bt_hog *hog)
> +{
> +       bt_uuid_t uuid;
> +
> +       hog->pnp_id_handle =3D 0;
> +
> +       bt_uuid16_create(&uuid, DIS_UUID16);
> +       gatt_db_foreach_service(hog->db, &uuid, foreach_dis_service, hog)=
;
> +
> +       if (hog->pnp_id_handle)
> +               read_char(hog, hog->pnp_id_handle, true, pnp_id_read_cb, =
hog);
> +}
> +
>  static void discovery_idle(void *user_data)
>  {
>         struct bt_hog *hog =3D user_data;
> @@ -1376,6 +1449,9 @@ bool bt_hog_attach(struct bt_hog *hog, struct bt_ga=
tt_client *client)
>         DBG(hog, "HoG discovering characteristics");
>         gatt_db_service_foreach_char(hog->attr, foreach_hog_chrc, hog);
>
> +       if (!created)
> +               read_pnp_id(hog);
> +
>         /* Create the uHID device once every request is complete, includi=
ng
>          * the ones made once others complete, e.g. the CCC once the Repo=
rt
>          * Reference is read, even if some failed, e.g. reading an option=
al
> --
> 2.56.1

Nack, use btd_device.after_services to indicate HoG depends on
DEVICE_INFORMATION_UUID to be probed first.

--=20
Luiz Augusto von Dentz
