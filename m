Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314614;
	b=eoK8qq/uDm+PFwMhLYfdUrsq1mVY5L2gMthz5tGn7esjkMfSLjim7ihCO4xF6Z0GONW0
	 OYoEV8y35+4t+noMyIOfCx7uOFkGueSMO2sgsRszXqXj+dsf3/XRWcUc5Jb3CtmmmvvuU
	 fXr+4Tdd+waxI5O6/s8L6ipTzlA24EiuI5O8xoIDLEAfKkkXDqAknjT/1bgyHv4eR4bG+
	 TzCfJN8JwLRLEMZU9Ez1+HDKi1Nv3ToSDiqt/Rnh8UN+9DG5WsVM2BLE5tYTJKxkpddHN
	 v6xoR3cTLhZjems0mWkzksxdkDn9oc9Rvyfca62CYYramm3uH8BQMiW4UBpOUVzwhtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
	b=YW7qL2jzrhevID9retjLzXos8Z7Lth8WSFDqq1k2SMiD518JT5dZSz/fISSdvLA6vwxj
	 GzNWepTmJdtfh66m4lBFPeNaZIMhegXDLb6gMzPChmGiHy5uq3EiFWkOm+avLx9pqjkUZ
	 WIQS85THEJkqCFWcDYaysnPzqqIdAecAv7FB/h93xu9oCInXh9XJzO7/Qi/f8pIKdmjrF
	 wEUtBKgZ3Bmq+qbtVhKpxVNY1ygoaWKK/CaBPxZYhJd+Q/WllLxEqKYAOr8S+oFW/dM1m
	 xN94UeNVUfDsIh/vzMzYKkIwXNSlXV0ki7ZgN+AFy8IO8j9f1sUTLjsrf8mad1skS7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5nEfHwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1D5606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 16:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5nEfHwc
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b360828905so136935527b3.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 08:16:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314613; cv=none;
        d=google.com; s=arc-20260327;
        b=lML7yj7LKL1iEmEWgZVxGYWGmQhPI3mBnhW+l2vQ94ivEc77Z6d08sTLbpIW3pgM9N
         INV/P50SprlgKArFCVxNYvnYHj7/t2UAuO2B5gC/4wQ/83V5KH1qsIf/YTiiyrEEY0mM
         SgwxTApWXgFhDG3ZHVb8dkLmO5IdI53eA6A26ThsOKtcUDjxv5NX3Y5W1Rea50E43xsC
         aGOqFUyDl5TwlFC3M+xNGmMB1Tugs3KnOnQuqCbWsi7Xg4J85QdgxMG8UKBYTmbNf5sN
         IQjDFRpTKIGwS2f0dy6WpWFpg1k9a7YuPyJEes7ULhYfDNvYlfHkbyoW2La0EgZ9iCHq
         9+pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        fh=Rwzbhom0dTT4lDpqDgMQCWQfB8Q4P+jBps2GMBDAexs=;
        b=rurCorCc5yF5swt8bclBsH966YvDtjG+51vj669P7ZJdI6P9dpWUDgfUitkvotf6Vl
         dIHnWwfCwXtJ/TbV6t0N+/ocKbc19HdvQ9YVSUjMPXs8Dnh532cANXyQxDGo4gTirG4D
         BRD2MwHDlxf8HNxLGh5osu0PJNU3W7/ST3C4wwgLQstqkD5yjX52zkr2k9iYG0Sg731o
         XT6QQimZ8EbS4Ddo1SR+CWAg+UT0Vl1zq0rbActhYQjeOequAlJA+x5LD8mhP2YfLr/A
         5UKFnY2//NbCHWmxpf9P7Eww4s24+BjSeh5RWMwtEF33wOgRh7SpNYOsCJwiESA4lzw4
         J5+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314613; x=1796919413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        b=I5nEfHwcmuKZOEsFEfxfwwyjq2kU0wO8BLfeMARfB+n51DQRIKlZ/BSXPal6JA6Swa
         8o9F8RgHv7LMhYVIcmvGbxUOxhlNMkgb0LvhmT1nhz+5Y+fRzESgJHNEBW+KJTTbamEa
         TC5uHrAMVlJUGhgdefTZYLDU248rpT1rMKeeUSiDx+izxF2mJfo3PzPXkXCqBAo9GsjT
         71eb8hrJxcKA/UrKPwKIsb4zwi11xHdfL/3bhhGgPjIxDSiKZ9BgPxra0snHulgTrLQM
         kIxRh/O21m8ga6+SA+U5R7RgHKXEvGW2GonRvaCKuuNwMYUEMqEeFy9jl1/quKfkaU/P
         N04Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314613; x=1796919413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        b=MmW6y3P/F6C+BxSKyXGBtVSJpaFC1SMlZMQp37kewUH43a6xk6zx8pvbfzcsiplJkz
         qBTDywLN0nRhMOTQHxPh8RnZfbBWkEkRnXcudHovTAgSskcJXIyW2sb1B0PMUMH/V2fC
         dgnhko3vqRC28N3z5ufn1l0KpGNcxvUOOGFTRFY8rIwedBx42507lDOVvBSeqZbgslKi
         qij4CCNGdY8QtXfvvkgvU/1rNIf2ctT5vnjxzEPrF7HManGbVI9O5nq/HopAGA9ehDGL
         G0aYxXCIg87huSnNe0srFRUmJpNLsIug5aE+eaPOiPQuUm3j/5G+RujLt227Q0k7Txaq
         9ZyA==
X-Forwarded-Encrypted: i=1; AL+hErH5Awj6MW/48oT0kLx0BW/A/+UKjLWUEDwfAXji6IEPYqoZQxDQM+sMPx/daX6DcbE6cXcixZxjAd544IqVg2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GUGGjoz7GPD6IaE+HrGJpvlN5pBkS0zNDGKUiHPA+rF2BeBez
	5rFV5H62mg4D9wus4rkw0FvexuPlLpjW9zQuAG04CIldlyLv4exGwRLALcyXLxhkVM7MFTHtcS+
	UsbjMow6KbJIvh/bZAP6Fl2EZIMH5jg0=
X-Gm-Gg: AZFdTZdEr0vG0ktlLTZXixcdIazJ4abYovCoiMTpSEF3oq0MKww7ReLWHJzQd3krhzV
	vKZ3jPxRME6MB9s3iX3qu18opGOJY+OfhornE5z8mlyYQkxlrQzUguTQIbTwBkUax3sk7CTLxx5
	9oqsiie/991KEQIBHjhdR5xrGyotfMQULfRR81mktgLqPX5EsKWQGzEK4i/03rSdw1evICwLvsy
	9hG5xIjnU/zT4qBkgdco6cGaJJ8ArsTWE8ucUT5RJ1uZRNu16b1fretx5Mh3cIeQRURMmab84Eg
	XjBolf9qXO2ViXi4ht+BBhG2EpIY2KQ8VbY/bOTNhDZdS76fjFVBIxieDa4U8SS7w1C63M0hY2F
	5tJqhTiLJptWPGbyhJJP20gMLR6Y3kLAZkMyVHJHO/GStpO+1R89qOrPHAUzTFXWnJ3qlVQRT8n
	IZK2QnBNL98FWzEXeszHEP6ovgP289llUmHBs0ZP/S1m/5Rk9IyfLNMgjp1lY=
X-Received: by 2002:a05:690c:c4e8:b0:8b4:ef8d:88a9 with SMTP id
 00721157ae682-8b52031b991mr177667297b3.12.1796314612969; Thu, 03 Dec 2026
 08:16:52 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org>
In-Reply-To: <20261203105952.3324247-1-sashal@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:16:40 -0500
X-Gm-Features: Aa3M54op9jSIUTehDBT61s4BprHB6jYWZhWyLX99YSNtCn6P28VQx2hzfDnYQU8
Message-ID: <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>, Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, 
	Rosen Penev <rosenp@gmail.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sasha,

On Thu, Dec 3, 2026 at 5:59=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> With clang 23 and CONFIG_WARN_CONTEXT_ANALYSIS, which drivers/bluetooth
> is opted into, btintel_pcie_yoyo_send_hcmds() triggers two warnings, and
> with CONFIG_WERROR the build fails:
>
>   btintel_pcie.c:981:2: error: mutex 'data->hdev->req_lock' is not
>     held on every path through here [-Werror,-Wthread-safety-analysis]
>   btintel_pcie.c:1049:3: error: releasing mutex 'data->hdev->req_lock'
>     that was not held [-Werror,-Wthread-safety-analysis]

Can you give some more context so I can try enabling it in our CI to
avoid committing new code with this problem. (No need to respin just
want a lead to enable this sort of errors in our CI).

> The function takes hdev->req_lock only when its caller does not hold it,
> and releases it at the end under the same condition. The analysis cannot
> match a conditional lock with a later conditional unlock in the same
> function.
>
> Move the part that runs under req_lock into
> btintel_pcie_yoyo_send_hcmds_locked(). Callers that hold the lock go
> straight to it, and the path that takes the lock releases it
> unconditionally. No functional change.
>
> Fixes: 738af1958d2e ("Bluetooth: btintel_pcie: Dispatch yoyo triggers at =
timepoints")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Based on bluetooth-next (738af1958d2e).
>
> The two mac_access_lock errors of the same kind, in
> btintel_pcie_apply_yoyo_config_sets(), are still there after this
> patch. Rosen Penev's patch fixes those:
>
>   https://lore.kernel.org/all/20261126000439.318058-1-rosenp@gmail.com/
>
> It needs "git am -3" on today's bluetooth-next, and can go in before or
> after this one. With both applied drivers/bluetooth builds on x86_64
> allmodconfig with clang 23.1.6.
>
>  drivers/bluetooth/btintel_pcie.c | 111 +++++++++++++++++--------------
>  1 file changed, 60 insertions(+), 51 deletions(-)
>
> diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel=
_pcie.c
> index ab24c3c75f1b0..a5bef0b24773f 100644
> --- a/drivers/bluetooth/btintel_pcie.c
> +++ b/drivers/bluetooth/btintel_pcie.c
> @@ -923,65 +923,20 @@ static void btintel_pcie_release_mac_access(struct =
btintel_pcie_data *data)
>         }
>  }
>
> -/* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a=
 timepoint */
> -static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
> -                                        enum btintel_pcie_dbg_timepoint =
tp,
> -                                        bool req_locked)
> +/* Send the HCI commands configured for @tp. The caller holds hdev->req_=
lock. */
> +static void btintel_pcie_yoyo_send_hcmds_locked(struct btintel_pcie_data=
 *data,
> +                                               enum btintel_pcie_dbg_tim=
epoint tp)
>  {
>         struct btintel_pcie_yoyo_hcmd *hcmd;
> -       struct hci_dev *hdev;
>         struct sk_buff *skb;
>         u8 plen;
>         u16 opcode;
>
> -       if (!data)
> -               return;
> -
> -       hdev =3D data->hdev;
> -       if (!hdev)
> -               return;
> -
> -       /* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to =
match
> -        * the order setup established. Suspend and resume do not hold it=
, so
> -        * take it only when the timepoint has commands to send.
> -        */
> -       if (!req_locked) {
> -               bool found =3D false;
> -
> -               mutex_lock(&data->yoyo.lock);
> -               if (data->yoyo.enabled) {
> -                       list_for_each_entry(hcmd, &data->yoyo.hcmd_list, =
list) {
> -                               if (hcmd->time_point =3D=3D tp) {
> -                                       found =3D true;
> -                                       break;
> -                               }
> -                       }
> -               }
> -               mutex_unlock(&data->yoyo.lock);
> -
> -               if (!found)
> -                       return;
> -
> -               hci_req_sync_lock(hdev);
> -
> -               /* A closed device rejects the commands and a user channe=
l
> -                * consumes their completion, so __hci_cmd_sync() would o=
nly
> -                * fail or time out into a controller reset.
> -                */
> -               if (!test_bit(HCI_UP, &hdev->flags) ||
> -                   hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
> -                       bt_dev_dbg(hdev, "YoYo: hdev down or user channel=
, tp %u commands skipped",
> -                                  tp);
> -                       hci_req_sync_unlock(hdev);
> -                       return;
> -               }
> -       }
> -
>         /* Held across __hci_cmd_sync() so cleanup cannot free entries in=
 use */
>         mutex_lock(&data->yoyo.lock);
>         if (!data->yoyo.enabled) {
>                 mutex_unlock(&data->yoyo.lock);
> -               goto unlock;
> +               return;
>         }
>
>         list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
> @@ -1044,9 +999,63 @@ static void btintel_pcie_yoyo_send_hcmds(struct bti=
ntel_pcie_data *data,
>         }
>
>         mutex_unlock(&data->yoyo.lock);
> -unlock:
> -       if (!req_locked)
> +}
> +
> +/* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a=
 timepoint */
> +static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
> +                                        enum btintel_pcie_dbg_timepoint =
tp,
> +                                        bool req_locked)
> +{
> +       struct btintel_pcie_yoyo_hcmd *hcmd;
> +       struct hci_dev *hdev;
> +       bool found =3D false;
> +
> +       if (!data)
> +               return;
> +
> +       hdev =3D data->hdev;
> +       if (!hdev)
> +               return;
> +
> +       if (req_locked) {
> +               btintel_pcie_yoyo_send_hcmds_locked(data, tp);
> +               return;
> +       }
> +
> +       /* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to =
match
> +        * the order setup established. Suspend and resume do not hold it=
, so
> +        * take it only when the timepoint has commands to send.
> +        */
> +       mutex_lock(&data->yoyo.lock);
> +       if (data->yoyo.enabled) {
> +               list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
> +                       if (hcmd->time_point =3D=3D tp) {
> +                               found =3D true;
> +                               break;
> +                       }
> +               }
> +       }
> +       mutex_unlock(&data->yoyo.lock);
> +
> +       if (!found)
> +               return;
> +
> +       hci_req_sync_lock(hdev);
> +
> +       /* A closed device rejects the commands and a user channel
> +        * consumes their completion, so __hci_cmd_sync() would only
> +        * fail or time out into a controller reset.
> +        */
> +       if (!test_bit(HCI_UP, &hdev->flags) ||
> +           hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
> +               bt_dev_dbg(hdev, "YoYo: hdev down or user channel, tp %u =
commands skipped",
> +                          tp);
>                 hci_req_sync_unlock(hdev);
> +               return;
> +       }
> +
> +       btintel_pcie_yoyo_send_hcmds_locked(data, tp);
> +       hci_req_sync_unlock(hdev);
>  }
>
>  static void
>
> base-commit: 738af1958d2e7205008ca818352199ae8e454509
> --
> 2.53.0
>


--=20
Luiz Augusto von Dentz
