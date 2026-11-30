Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061819;
	b=eo1leubcLE9X4grmwg932tmOWUsv1U6htjnsJgxKsKxAttUjieiZPP3ViWUCU5GYt4yk
	 HnIgLaJIYXTfzI8pbEXb0I1hSaTFXnENDeQJyN3DJmmRz9I06ziKzwjKesIQ7fls9TnK+
	 O19c65Ewaf5cZEx+55eBHxk72XFQMUak4ZFb/yNa/+o7oLRHFILGaP3EvoqTpI7WqLBnW
	 MNYSQhHmf/oexx+61PRet5ZAxUGdfl+wtJdVNrehSzpI7nwMtuDnFRf4PdKXvBiKYi+st
	 ppsU9uLKmch64+QMORjSPJuaQGRZzcZ3EKmy3P5ywekvcZJKCua/FTV0FHHZkDNKQMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bV+Q1ZqzRWaL+Jds8C1cPtkC54xgYUq4tTQokdeRqLA=;
	b=FoA1OnD41YV5t0QQaAj/fTkIRRAe8oHZ1zMS5sMESzBymwcyJiq0jYkg5g7ENrlp+nYm
	 Qx7D6U8H70e2lkZwymnmNFbkjnSoEkw3WkXUb5OFhYHUwhzSkzBX4uUSVLh/2rEPzOUFA
	 ySVi1qiRpkqYZjfJzOjpPDg9z3GQ/vc9lEziAlQgRXigH4O0FvZ8jdIDGmP5BkbAe3jPZ
	 yuFIALzKB10QCKuSHGk5ahxTMpupgWfe1d/V0G1WVFjE577oh3EfIaHoUvfuHKmwNBznw
	 ANDzI52bAtRe75CsrhVZpXJhTHSXI7w1dC4K14nCtmMo7J+oGLTR3CI/6ZGnYQdIyVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlB2UL+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141DE606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 18:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141DE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlB2UL+Q
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db8985419so381742d50.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061818; cv=none;
        d=google.com; s=arc-20260327;
        b=BdMUHl0z6M6Mwx7uEZKckoTkhfYnznSVkUPBCRHg6eY+7dCXCEuEKOR8y9kMuty3jj
         FZNtGkOQXOFLrscaccIFbJNgcQOcMVqnKSjdjiooKj5KmQUwOyurfKbJXxw1chc9qbKD
         H7MmEsh5RF7noGCaV9h1PsxWT/YR6ka8SntvZFUzawldef9pKMoyfFwnFTDs+V+cZWa3
         58ZhXg/3OCZdCo4qFWQsAyBwSRYiF8PNmviS0Q9w35bGhGgPKKcU+rwj9m5GcCcWGEy7
         zd/zIdjNaRrBykAgmf+E4HZLJHf0mmXGfmKnJZKU2epNCVY6U/a44bvIRlE99RgIxuCX
         Z2WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bV+Q1ZqzRWaL+Jds8C1cPtkC54xgYUq4tTQokdeRqLA=;
        fh=zPJvwMGECCZKqEagkGCCh+tgvAQo+D1GIQq7Mvr51YY=;
        b=eI2XID3ToXiAAM7BLfT3sO5dPCUjLcekUkrBytFc7JZu2hnkWEDT0HxzDy7/OvX4RY
         9i3Se1THb5CwhYWLlbW2Z7ihRdI2TaCLmxp4gq++e3TxWzz7nBrx7k2H29R8hOQ3cRFP
         A61wi5YmZdXhtiKr3jlf8AJUmB3OMpuWdRZaYPlPExWxo1a46GV40qRviXjQzv+tswrp
         K7zlmWYkuWG8whzp/bHix41bIa6UNFHJXbb3m4k4UaBDkK8bGmOuIoFyRJe0kEkf1I1q
         Z69xKkZgf7UdyCnHozgExhqy0oPU7VyeQcJBylxoAyjP7Lh8eQgNeNqEDiNgZPALR2wp
         4txg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061818; x=1796666618; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bV+Q1ZqzRWaL+Jds8C1cPtkC54xgYUq4tTQokdeRqLA=;
        b=BlB2UL+QNAYbKt5feQJYFrY+r4Lp7BKvYdFdlEF8aj70VejIfNPsrWKgag3HhYKwAl
         M/x9Ku0MIWymHfxhELKDFomy4I04Nql1C5OVrzHkGDBkpW2e0gXEXgSBsjXv7Clw9RS/
         WgWby6SM6AAY6Cw6xAb+8/CyMbWLktsGyQKZmdlinj/IeHHqd5mp7XUrr7KqbuS7XMYv
         1WqwjwNMQdo+86eQNNmrJM8tWBp3Q/kr5lanVFwoIpBSi74dVVK0K3q4SOACHA4ou59K
         9HN7tVGrCv6hGEc+B/+Fy/D/gb0Nr2DnDA6MQ1Jc7d1TZMkiZRVqIvU67OdWCRGIWoyR
         4oTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061818; x=1796666618;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bV+Q1ZqzRWaL+Jds8C1cPtkC54xgYUq4tTQokdeRqLA=;
        b=diADGjEWASTYMVSm/lZxUOrCbnzPcowkD6J/VxnUMgOqNzO0a4D6bnz0znGy1LLiag
         U5fO6d7MAsfDnY6KBEqKCY2cwqGysJF768IF1CFLhlxJQtmL4iwhYJ0BppR9KyJZZUar
         fwO5T6DSlnp6407YE/F/ANX9PP2s+IcJKAPI+ghvQ+R0soxJwLAdDxERGXWyROo9o04D
         Rd1wMiLpp3JhRwgix9qjK5MpFtsg/FhMwBuqdGapx4KF32eu9Wjq1YhtvZLU+qz8cUW7
         zoqspmoauTQyCgXC4AlUMzjBnob40/A3BAeSxQGNOloFnk6nCxMwmJWa2sk55DHTADdy
         0pig==
X-Forwarded-Encrypted: i=1; AL+hErGHrkH5SSJs1E8iCksq78jOut9o8lFT2F0U16AcGJvpf5ZBTfgYon78zgCty8ERCbT+yVQdKXxoL0YFr0QwI3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Elg6QfmR0a9cbzSozMUvuY2WQXuk3FMmxov2zzALlLIygWIEu
	5T8RHR1+F/dOazKUe3RQOn6Bfg5tGPV17IpdWhStrr66cPh1l+ZgDhUbVQ9CyZoagBOKyvbo+NR
	lQG+/Zv+IOWi/AUd5JX/UQ/dM2isb3V8=
X-Gm-Gg: AZFdTZddZAt+elRdnilHLR7Ix7lq7vWza4zowwJnMvQcIBWzzoDMYlrVyDrCHOohr/b
	r1fWvBUj8Y/N6K83saYlO3iyRqgLtTwcl+Oc/6xMtAno7i64MAVfDVTQBTH8nfbzfErqMBnZlEs
	/MQrxL1odhhsS+p/yciNbk90BXu4DtnmvfZQh3hRMyZecWMuUN1drEWoTkASjhOu4XfZg6ESzF0
	pzIfTvXC8EkKVrsvJOtOgGGS3BQ7Se7SCbIXug7tiND44im1edYIZYc6fnsC/b6gyPpQxSixP6Q
	a7z+VlSS8e/zVfT95FVfG+S+webZx49p+TAB5B8tRehADSqvgGTeWd+1yHrR5EMbsiwLES0XLpE
	SOiP5/7/JghAY86jioE6lUzqSIMHmcGc/+5WB/enF3ApcaoXGftK5KZZ2+o20GgEuuNY4MK5Lrj
	1OrHsvEFgYTDUHSt9AB6ruGhPp87ovI7Ro9q8ZQZb2IbQ53ldnPTxrufAc7bM=
X-Received: by 2002:a05:690e:43ce:b0:67d:c7ea:fc9c with SMTP id
 956f58d0204a3-67df42c47b2mr10540390d50.4.1796061817729; Mon, 30 Nov 2026
 10:03:37 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-btusb-mt-usb30-v1-1-b23101b58349@flipper.net>
In-Reply-To: <20261130-btusb-mt-usb30-v1-1-b23101b58349@flipper.net>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 13:03:25 -0500
X-Gm-Features: Aa3M54rdR8ay5iYBVv9iL2WO4QClcPLmyKfOL-nX_EWRHyvX2wchtOtas3GZTCM
Message-ID: <CABBYNZKydb-Mkx0RoseXbRWHu0Nv+bhXbSasjxANUpP25gxyQg@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Pick the MediaTek ACL OUT endpoint by number
To: Alexey Charkov <alchark@flipper.net>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexey,

On Mon, Nov 30, 2026 at 7:27=E2=80=AFAM Alexey Charkov <alchark@flipper.net=
> wrote:
>
> Some MT7921 modules list two bulk OUT endpoints on their HCI interface:
>
> T:  Bus=3D02 Lev=3D02 Prnt=3D02 Port=3D00 Cnt=3D01 Dev#=3D  4 Spd=3D5000 =
MxCh=3D 0
> D:  Ver=3D 3.20 Cls=3Def(misc ) Sub=3D02 Prot=3D01 MxPS=3D 9 #Cfgs=3D  1
> P:  Vendor=3D0e8d ProdID=3D7961 Rev=3D 1.00
> S:  Manufacturer=3DMediaTek Inc.
> S:  Product=3DWireless_Device
> C:* #Ifs=3D 4 Cfg#=3D 1 Atr=3Da0 MxPwr=3D160mA
> I:* If#=3D 0 Alt=3D 0 #EPs=3D 5 Cls=3De0(wlcon) Sub=3D01 Prot=3D01 Driver=
=3Dbtusb
> E:  Ad=3D81(I) Atr=3D03(Int.) MxPS=3D  64 Ivl=3D125us
> E:  Ad=3D01(O) Atr=3D02(Bulk) MxPS=3D1024 Ivl=3D0ms
> E:  Ad=3D82(I) Atr=3D02(Bulk) MxPS=3D1024 Ivl=3D0ms
> E:  Ad=3D02(O) Atr=3D02(Bulk) MxPS=3D1024 Ivl=3D0ms
> E:  Ad=3D8f(I) Atr=3D03(Int.) MxPS=3D   2 Ivl=3D125us
>
> usb_find_common_endpoints() picks 0x01 for ACL OUT. With it the controlle=
r
> scans, but connections never complete. ACL data goes through 0x02, the
> endpoint that pairs with the bulk IN 0x82.

We probably need someone from mediatek to attest this is how it is
supposed to work or perhaps there is a bug in the firmware, etc.

> This follows the module, not the link speed. The same module lists the
> same endpoints at High-Speed and fails the same way there, as it does wit=
h
> every Bluetooth and Wi-Fi firmware version tried. An ALFA AWUS036AXML als=
o
> lists both at High-Speed, while a COMFAST CF-953AX at SuperSpeed has only
> 0x02.
>
> Prefer the bulk OUT endpoint that shares its number with the bulk IN one,
> so modules with a single bulk OUT keep their current selection.
>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>  drivers/bluetooth/btusb_main.c | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index 95398e2ca098..b95098a98767 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -2995,6 +2995,33 @@ static int btusb_recv_event_realtek(struct hci_dev=
 *hdev, struct sk_buff *skb)
>         return hci_recv_frame(hdev, skb);
>  }
>
> +/*
> + * The ACL OUT endpoint shares its number with the bulk IN one. Some mod=
ules
> + * list an extra bulk OUT endpoint ahead of it.
> + */
> +static void btusb_mtk_find_bulk_tx_ep(struct usb_interface *intf,
> +                                     struct btusb_data *data)
> +{
> +       struct usb_host_interface *alt =3D intf->cur_altsetting;
> +       int num =3D usb_endpoint_num(data->bulk_rx_ep);
> +       int i;
> +
> +       if (usb_endpoint_num(data->bulk_tx_ep) =3D=3D num)
> +               return;
> +
> +       for (i =3D 0; i < alt->desc.bNumEndpoints; i++) {
> +               struct usb_endpoint_descriptor *ep =3D &alt->endpoint[i].=
desc;
> +
> +               if (usb_endpoint_is_bulk_out(ep) && usb_endpoint_num(ep) =
=3D=3D num) {
> +                       dev_dbg(&intf->dev, "using bulk OUT 0x%02x instea=
d of 0x%02x\n",
> +                               ep->bEndpointAddress,
> +                               data->bulk_tx_ep->bEndpointAddress);
> +                       data->bulk_tx_ep =3D ep;
> +                       return;
> +               }
> +       }
> +}
> +
>  static void btusb_mtk_claim_iso_intf(struct btusb_data *data)
>  {
>         struct btmtk_data *btmtk_data;
> @@ -4621,6 +4648,7 @@ static int btusb_probe(struct usb_interface *intf,
>                 hdev->reset =3D btmtk_reset_sync;
>                 hdev->set_bdaddr =3D btmtk_set_bdaddr;
>                 hdev->send =3D btusb_send_frame_mtk;
> +               btusb_mtk_find_bulk_tx_ep(intf, data);
>                 hci_set_quirk(hdev, HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_=
CONN);
>                 hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
>                 data->recv_acl =3D btmtk_usb_recv_acl;
>
> ---
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
> change-id: 20261130-btusb-mt-usb30-a91fd203a083
>
> Best regards,
> --
> Alexey Charkov <alchark@flipper.net>
>


--=20
Luiz Augusto von Dentz
