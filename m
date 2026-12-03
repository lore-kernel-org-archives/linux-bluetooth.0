Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313638;
	b=nlKFOrNuWQXSdYr7F8gypGFCRqY2Upl9K9AEVE89vxXHAzL93fFwgEhFgP4RU9xbNv0O
	 tMHMtdHUREkVIxOBZSI1XzS9Hq5MzLBiRwmMRV3r23aEOWzGpAKcu4753ePm5SWDFfIor
	 UQ2exh2BkbBYZ8tRl5GNm37DYsNKa9x/lCsM9uwbTPMWJ7RHeUckr4rdCDEx2IjcnmJyK
	 hE4s7a79IPJwFZViw6oMnvN4ebjahwxLOU0qzLM6kZGS6SFUQwqNcebAmRPr4o9dH+MU2
	 vVwekGW04watoONqOTVn6gi6OEXnwFD/fOeRnpFRIJcRV5Zz4onDvukxaiHoOaTidcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9dwlwupqHkkz8t7L+bK5rgSr4Wiky5uAOvnqBr08vHI=;
	b=UlKwlDYH7c9WLPrJ4PCeqnVEFgUOW3K0/1x4q7VuUGQ/zeZ84gjGLs9lAIl8NV6mzE4O
	 i022zPD1z1oUHKoCp1YB8jlUPFEEnM+4rSqf6quEUxczvuA/+YHtDROS/Jpw1U5odKBwl
	 eju/s4kKs7DUQtRLgdymJNqEAXviDLqfwn9hb5+6yzCnPmTqjIZwyPwItvCkE6IeHSu/I
	 +Q6+eDCvvt2Qk3r2auu+Ed3OuxrvrPsQXCe8IMsnzLqBRMq97WOv1JGAKbBqU/bZ9EuBK
	 3sQYNfME2Sn9kajmOdMJy4ll4xZg+fc1tRxpWHG/1ZBSVOI+XtYlZn+CXvBfASo0A6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyCRNZXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEE0606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 16:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyCRNZXv
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4ea3c5afaso104659387b3.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 08:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313637; cv=none;
        d=google.com; s=arc-20260327;
        b=MFgTOzDGbgPtaeKZfEKjPOtQGnk8ZTEdd2KhJT60+cyZEFS6hmdpZeVSrIpW3MhfC7
         mc2LaJW38ETp+52mHRuh26M8nHbQCTCaY77dFtUF2hIj3MOZVNYGOEQlj+GALpXKiWE7
         VFf6tI6VaUF/gwG7liIBfk1JjLduzIUqPcAbKmm/HHhv/yJ8FxsiHu8M1bFx6BMwlct9
         NC3yDD+75Fw9aPSKD3fbsln16lxEXeOJRsACkVvzpW5Ue8dWb3HywPYwRiTUGQHth4WI
         Lb/vzCplMANChXkX+n+gNiq0HcxiPnEinbBtw2Ln0oe8KJ912ESbpTOPFuccNRlcktxE
         oLDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9dwlwupqHkkz8t7L+bK5rgSr4Wiky5uAOvnqBr08vHI=;
        fh=LUWgbrUuhMtahyXO6QT454ErJE9yEFx36d0SI3GxXhQ=;
        b=jMqMh6Z4lf7KeQiv0s/i43QV5DniDDpNMNdC69tPrxjVP0sPYPjTSS/IuQxDI8eB4l
         HaWiaprYJFhmJ2X+Fi7PLthjsSfGxren1Piv2L/f2+OCxVqOzwoCi42HTEzR7/3OgL2l
         sYIikzWWi79ReSFyQT06Gu11U16GkPSR7XInm3dGlMnV9U4L20yPWKU7HHHZYlG7xT3V
         tZ35EQU4xrfpHw0xvMai7rahTvBqY9gYZ72P8Af6tIKxpx35YwrKC6CzD1YlrhV09ZQm
         V+7ffatR7zdbrVBdOO+m3TSuSCVhZlzNgY62Uc2VyyN9JPU6QelqsZzZ/sNvkqPE/1HK
         oVwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313637; x=1796918437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9dwlwupqHkkz8t7L+bK5rgSr4Wiky5uAOvnqBr08vHI=;
        b=jyCRNZXvRcXoH8sKARfwXs0NaIyI3a6/dtyqQi5Xr/W5ITBbgKwGM2wO47zIEJeU2w
         /sYsJka/ZOl5LvdxOzgoTuMTVEhthMopUdZpVVChHmgpp193r/p9QrtKBnOQ+BrkFfVK
         ImUVDYFNgqtiouqwzrqZ25Gg7HmPTmqCKtrVi7FXRa57oquvZniNlig8fvuzhHgaNWAZ
         +D79i7XIQN8TbcgYLg0odwv7X0D6qEyCzVxZbpPSrzBiYG1CvgiUm55RiRcYbW3Oal+g
         /vuLiSJKz6hGD7QQEB071SK3+6ZXjl2srbTsdqPS1YduYzgnPXsbp54LRGXLkScmBzvi
         +GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313637; x=1796918437;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9dwlwupqHkkz8t7L+bK5rgSr4Wiky5uAOvnqBr08vHI=;
        b=2Mloim/ISHPOA+YI3wz/1IwV/FMhR6SVLGVt8dqKh1PiWAUkFaz6hL96sBmzMZ5m7c
         jzGuN8I23tRf0iw7yxJj8NkHohvghEEXK9c/zPbjNmgFJZOTdjuUgtHo/SVmhwDHRKgx
         QeP78S53T4AnanDWxQHXXaqtExGxB3pucwHJVFCpYvCG/Wm//epZFASjn5cKlsDmucsJ
         L8UtTYNFnKdtzIU/SlYJZjjGwJ8Vr38IEu4DL48lP8/x0ShMDJ+gArldXOYBM3XZWZmi
         Tnodzki/03z7zG08UOlN5MviUqsJia5RflLV2hbHHsP1j7JSkDwmgkX6Qode1zeR9+JS
         eqDw==
X-Gm-Message-State: APuU4Z+zJK2SNrQCz/bWqSdaXlbgytEZR/9pr93Y8FTTHIcg7QrzvBNs
	sPewA8Gwo8oHvPaAGaWeNv5JlGJNBBBjyX6i0LNk1Y38GBDrjz4XLPM9RnksP7bTLqS7ejZJko+
	SIZdAwV1M69G/OrY7S5nWzwSTayUHFLOizvM5+pw=
X-Gm-Gg: AZFdTZfbhPm+gmkPC5uAO9JjtYuppVSZgYF+bMKl6qTtTHingYp8IeVRGO7F/3OrzT1
	OWJPMI6ElmJX5VGyhDtZxyUkswvLoB5ItD7xzP1VqvXQ+4Tcl7mlMOvfpLfwbyMjRD82aHxH40P
	cP2yd7P8Wz6yLgeCRB0aaYbQMGnOFiex1+K4hWo9rtpEsozXFjSt5vADYR5pCersttl1cTfoO8V
	SZqdLKNhzqzM9FF07V2jpt8XrIY1fb7gZsAJ07NeBfIZ79CSQXSxEM9k1EXVC9U6hpkTRNOILno
	OWrWVzjsHDLTpoynsZcbA1x/Wu/6T6LsCb4o6uKPEe0jIHns4jvORmMW6aX4cUydXE8So+TGUAB
	QRLSJ7z6DZ14V8y5vdNYwo5+vJVAFpWrZ6tA/EUHJ2H2nG7K5EOPLXpgtoAVONJnHmaszm1a8GS
	yVXh3qMWKsOoRxfCsOKfxmSs776nCYH1htfoDXnOn+ZX4hfjKfciG6nPdFrZU=
X-Received: by 2002:a05:690c:6a04:b0:8b4:d882:4a1a with SMTP id
 00721157ae682-8b52032b647mr165214417b3.9.1796313636377; Thu, 03 Dec 2026
 08:00:36 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203015454.3566161-1-cochcoder@proton.me> <20261203015454.3566161-2-cochcoder@proton.me>
In-Reply-To: <20261203015454.3566161-2-cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:00:24 -0500
X-Gm-Features: Aa3M54qpXM0ORYI-z2Jtipvqw2mhtllSL51hOn2JY6nWFJFxGDUTMzEU79Hacxw
Message-ID: <CABBYNZJnhf4jjT-5pxxi8mkwZyNstwaej3t0EA9KdPOvaLmS8A@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/2] Bluetooth: Match LE connection update completions
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Wed, Dec 2, 2026 at 8:55=E2=80=AFPM Kyle Pepper <cochcoder@proton.me> wr=
ote:
>
> LE meta dispatch completes synchronous connection updates on the
> subevent alone and supplies success without checking the event status.
> An update for another handle, or a failed or truncated update, can releas=
e
> the wait as successful.
>
> Match the requested connection handle and require the complete event body
> before completing the request. Propagate its status while still dispatchi=
ng
> unrelated link updates to their normal handler.

This can only happen if the command is not submitted via cmd_sync
otherwise there shall only be one outstanding command, if this is
caused by the controller spontaneously generating a connection update
while a cmd_sync is waiting then we probably need to check the
response at caller.

> AI assistance: Codex (GPT-6).
>
> Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> ---
> Base: bluetooth-next 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5.
> Previous version (human-reported):
> https://lore.kernel.org/linux-bluetooth/20261202235608.3238527-1-cochcode=
r@proton.me/
>
> BlueZ companion, already archived:
> https://lore.kernel.org/linux-bluetooth/20261202160403.226082-1-cochcoder=
@proton.me/
>
> Offline validation: four W=3D1 objects; GCC/Clang source-extracted LE dis=
patch
> and CE queue tests; getter lengths 0..16 and baseline/negative controls.
> The exact source has no hardware, PTS or running-kernel lockdep result.
> Older integrated N8/MT7922 trials do not establish general controller sup=
port.
>
> diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> --- a/net/bluetooth/hci_event.c
> +++ b/net/bluetooth/hci_event.c
> @@ -8494,11 +8494,29 @@
>            (hci_opcode_ogf(hci_skb_opcode(hdev->req_skb)) =3D=3D 0x08 ||
>             hci_skb_opcode(hdev->req_skb) =3D=3D HCI_OP_NOP) &&
>             hci_skb_event(hdev->req_skb) =3D=3D ev->subevent) {
> +               if (hci_skb_opcode(hdev->req_skb) =3D=3D HCI_OP_LE_CONN_U=
PDATE) {
> +                       struct hci_cp_le_conn_update *cp;
> +                       struct hci_ev_le_conn_update_complete *complete;
> +
> +                       if (hdev->req_skb->len < HCI_COMMAND_HDR_SIZE +
> +                                                        sizeof(*cp) ||
> +                           skb->len < sizeof(*complete))
> +                               goto dispatch;
> +
> +                       cp =3D (void *)(hdev->req_skb->data + HCI_COMMAND=
_HDR_SIZE);
> +                       complete =3D (void *)skb->data;
> +                       if (cp->handle !=3D complete->handle)
> +                               goto dispatch;
> +
> +                       *status =3D complete->status;
> +               }

So I assume the following code is what is attempting to complete the reques=
t:

err =3D __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CONN_UPDATE,
      sizeof(cp), &cp,
      HCI_EV_LE_CONN_UPDATE_COMPLETE,
      timeout, NULL);
if (err)
return err;

I think we will probably need to introduce another function to
register a custom matcher if matching by event alone doesn't work.
That way, we don't have to change the matching logic above constantly.

>                 *opcode =3D hci_skb_opcode(hdev->req_skb);
> -               hci_req_cmd_complete(hdev, *opcode, 0x00, req_complete,
> +               hci_req_cmd_complete(hdev, *opcode, *status, req_complete=
,
>                                      req_complete_skb);
>         }
>
> +dispatch:
>         subev =3D &hci_le_ev_table[ev->subevent];
>         if (!subev->func)
>                 return;
>


--=20
Luiz Augusto von Dentz
