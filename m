Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540924;
	b=gtLBqdVNuif+Zegd5Akybjj3JhiHqKrOZ4NpMAEvfQQAAghNUL3NBQs03OTwBpgtMmfd
	 qHZFXZlkIv4HAGFYNAP5R2NJvEhWtYQ/bQag7g+QpYfSa22rj+UyQSY3yMrGUGFteKk/A
	 j1JB3npyFttdgXQc8jYc1NEy3I0ElBVJFaXBkFTwdt5JQKKSbGVNitDyTJcu41tDPk61/
	 3YbN1CksOTZF1kC8OoOiGf+GGhF29aPbaaTeCx/wnJo5jIspF8M4VUg9iO1w8qQwaTnWq
	 C6Q1dr7cqtJdhuK+72FgPIEwz9Q7hRYqb1pMRaE8Ha0J3w+EHueVh5xWoSSjJdyYetw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
	b=5rYow3SaIYtv9ilZ7lrdnFuSGt4O0hGu7yKQRQj4h4F9QZOO6N0rNsNqeblXz4bT4nou
	 XEf1RxQE0pUDaWylKt21XBPw7E0YYoczDXtRQizyS1zHA6FNnfCMuWgMjgqR6nWm4XK/y
	 LPbVuvqfQtzn7Ggj9E21eX4eWl1fd+OXFksi7IYzAFHALQYNsTKyeSvZzxa9x2wo1/ps3
	 Q6akaw7vUzBYJ0DALF81Js3efAxhIxQQb40Utpuv50bHLd/fnymGETcK4sJTVLBkstoyQ
	 RMefyFI6hDRPHYSqbKb8QWAZLuezgmnuGyKzclbdp+x19NJWS9fMF+ogP78JpZGzufA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BmWvp/lh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24604606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 20:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24604606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmWvp/lh
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680c0245f7eso862582d50.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 12:55:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540922; cv=none;
        d=google.com; s=arc-20260327;
        b=a1onqGSlxNxDvqhiUCxVjk0bimuOHDlQlNcV3izIzBAnHFQeifMHsdBdHTrNGAskcH
         /y48USHXYyRdOxGEgejmTAYa7Pg/sxkccxv2e7Nql8a6gm0gDWLTESkFU4uQNeLp5whC
         KGgmZ9vHYvI9nD20hr2RkPMfX8HS+DPgbUBuTrNCxBUeKCqTmJbZp/mFNn08qMiJiG7o
         0Ep5sCb4JKlWTk7dCfg2raLCzYufyMCG2KYHVAwCW6uUU2qyKIoqUs4tTMLrw5kRPoq4
         BFRPu1ue9SY4hKoPqo2ACbvIQUGV2homFGqzHPj/Z9E8vZIHwlrmllGX92BNsM+UC9Xk
         iVyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        fh=eBUQWkWRAkbfkVwpkLP2R5synOSvZUhlWjTXkNiqgEM=;
        b=AvfeoYiJiI+rPXPRSqTG2N8Vqv19K65JDAgk8FRa3PBPMu8ChK1O2vnyq0c6Y2YUYf
         s4J4XsRXqmUTMFI9FeDGFbn48Vo5fkKGQKgjVmW0AN9OVSgC/MCVG94lIj+qW9TDBZ0V
         /s83kVWM7I0Wip2yyZRRklUSv4gMAPPxX4Ems11+jixKzLyLBYcdxMsV8/9FkUB56L0o
         L+pEj5pwVXe9SR5YHqZmne1AbdBUoYNy2v6XabnTboEZ6MRX3c0hZvSePb24/CrfzVoZ
         sUytfwINuI0C1P5tVl0TtQoEc5io7X0fSJn/yH9fzCSeKc8+kSiDczE1+8tvloSJT0mq
         Dovw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540922; x=1798145722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=BmWvp/lhXyovusqzi0NI9+F1PdUwKhGNpWWnK2M62oYoh/AqZS5Bj+2RTPRm91vSws
         d4Py5Gu1ohiPXB7y/UTW+dT9AB2uNz5UL96FRcBtLSQrGfePMQzKGBzw11i9dLtx14ZZ
         i69caT7WvXk+beTnIF6RpnWcjhH7wujDsBZldZpH9YdTiw3iMD2m/Epl6goPYNlw7mMM
         Gwv72IsTwse19zhaMo1YBxB3B1XUjlVikEMmpgKLaZW7C5cCIH/40KJ4KAv+eWqFYDwB
         sJEdIIW3vfgDZaJXcg88C9C5sZSbnH7dFmag2yVj+dZ/0B8S4Ml/yXdzj3nnRKKWEvlC
         heyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540922; x=1798145722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=rIYv/xalkSCPUw4HSzZAUotIxbHX/PKlX7kfkX5TeqrD2H2Q8Jxu+yfp9H7gxHAuZ8
         e/MKMnNHoh9Gjgyne8TVtnamqTLSDh3402/RxhdfaJ/GlNlFhkn7I0W2aXrOFoG1oLfU
         steC/H5MKExqqFYEdie6aBhxP/VDJ7e7X+SCicNtooJleadCf3DGOU6xXthRkmPbqxae
         VIQDQWlJiC+z4QRDWBzdspYy2MlV58HBd8Na7J+9gQUAEJ1ADXkA/KBDv8UyZduQAAIu
         yHuKDWpBh8oZ3CZx5mQAw/ynsesJzs0KztLFM33cp+KdNfJwJVqMrxThk8Ay+9/Mo2Z/
         8jRQ==
X-Forwarded-Encrypted: i=1; AL+hErHsFUaABjt5evOyLDr7J3SfBE8baEzl2F1CuYf+svK22U5d974FJMsuNN3deYVX1AGDKDFNafLmJ6xJiQzcabs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMUgvUeGFRje9dS+bUCdRYtVUwZXZhoH/iMVhrk4nRx8Cslmme
	9PYCFeFvOd4Wip/TBLBQ37PALn5HjQ45yUzxPCIxaaUYyQ1O7fQ50me4y/UV7lcZ/6lmYKYhrke
	8k3EFtyjaE8QJ0Bby1fCS94VvqIhEPVo=
X-Gm-Gg: AZFdTZd0NNyJ2QO6QbbDMla+ejmxJj2LfhVNCzLorVsIY7jB/ZbxWbTMz0INAqL/Uls
	k3tzc2u2cM5+eMJrx0guHy9zRDaNPvKl4ysH33j5E2GQB9kliXygv/+nvUKcHbICoEk4WsFzWYZ
	w6CY7Or/P5/jHrEWyeKD8hfTUjkD7SNrp0rCJKzgYo9c30xpRj/oW7Uy7fVXKL7LW8fhSP0CjYK
	NJxTQ2PFZcVg4OdQLLQQF9wTrA4Pnu81+dMQg1W1wL+cMm54Rpc3FFF8aaLvNH0o9N7ILKxSnoC
	mEBD2pGkgmIrp2MvY7mHVSdjiYEUfoxTUbgmVDfBcP/GYXgPWUeNQmNjzcusKth/3aiZ5auk+oH
	mllIsiD2pTtgTjd9U/thz419poVYh4lpLlxqXgFl/946StUZr9nf3K3fL8gTnGe81fg+CCrpBTA
	qDlj4bc9+hSgPzt3aFMlbR0ET4is7sMvRVcsoDaZbFBW/PqZ1vD62389SR/uridEDAg07TBTqWA
	H9DLEF6
X-Received: by 2002:a05:690e:4199:b0:680:c94e:c2d9 with SMTP id
 956f58d0204a3-680c94ecc09mr412450d50.26.1797540922576; Thu, 17 Dec 2026
 12:55:22 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com> <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
 <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com> <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
In-Reply-To: <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 15:55:10 -0500
X-Gm-Features: Aa3M54rJ4yaYXjSvqjYuqSp2RZt2Bk1mgfQDJGW2NhefCtvteQqFFUTs-XfTlvY
Message-ID: <CABBYNZL7cPwFFrf2EMRpswTrKOzHwL8gn9+EmUVz1TGYxGUZQQ@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev, 
	Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 2:21=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/17/26 20:01, Paolo Abeni wrote:
> > On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> >> Hi Paolo,
> >>
> >> On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com=
> wrote:
> >>>
> >>> Hi Luiz,
> >>>
> >>> On 12/16/26 03:31, Zijun Hu wrote:
> >>>> Broken HFP over HCI data path is also reported for the Intel btusb
> >>>> controller 8087:0a2a
> >>>>
> >>>> Core spec requires [Input|Output]_Transport_Unit_Size of
> >>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> >>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
> >>>>
> >>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> >>>> controller.
> >>>>
> >>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Un=
it_Size for HCI data path")
> >>>> Cc: stable@vger.kernel.org
> >>>> Cc: regressions@lists.linux.dev
> >>>> Cc: Kiran K <kiran.k@intel.com>
> >>>> Reported-by: Adam Reeve <adreeve@gmail.com>
> >>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@=
gmail.com/
> >>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> >>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> >>> This fixes one of the few known 7.4 regressions. Since we are closing=
 the net-rc8 PR
> >>> right now, do you have any objections if we pick the fix directly in =
the net tree,
> >>> with your ack?
> >>
> >> Ack, please go ahead and pick this one. I assume the one from the
> >> Fixes tag has also been merged for 7.4, right?
> > BTW the fix does not apply cleanly to net, because we don't have:
> >
> >      { USB_DEVICE(0x8087, 0x0a2b), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                           BTUSB_BROKEN_HCI_TU_SIZE },
> > //                                          this ^^^^
> >      { USB_DEVICE(0x8087, 0x0aa7), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                               BTUSB_BROKEN_HCI_TU_SIZE |
> > //                         and this ^^^
> >
> > are that somewhat related fixes or we can ignore?
> ah it looks like it depends (builds fails otherwise) on:
>
> https://lore.kernel.org/all/20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualco=
mm.com/
>
> I guess we would need a small PR with all the tree patches, directly pick=
 them
> all, or eventually accept the regression.

Yeah, it needs 8ea8d85924c3 ("Bluetooth: btusb: Fix broken HFP over
HCI data path for Intel controllers"), it looks like that we missed it
as a Fixes tag, anyway I would carry both since there are 3 hardware
variant affected, first 2 were fixed by the commit above and then
latter another variant was found with the same problem.

--=20
Luiz Augusto von Dentz
