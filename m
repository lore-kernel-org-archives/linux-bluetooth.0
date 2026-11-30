Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059918;
	b=S6XItkavLjtXMTx/2YeOyqKK2yPluluPlhwLz7F0UKsLM3JWKwp9RLiYm96a0bGovG6b
	 IMehW19s2PAgggVfrlCxjOindsIA4Mbfisx2tmLOrHNbzx40KvFtL6VNopcuZMX+uzEXG
	 WxkSBCSPXrZl+FqUn4u9NT3lT5Wtl3caJDHlFS8o2tvO1yTCorI1qVea1OYMDNJkA5en3
	 JiKYChP8oQl/jifFgsny5Zn/nUBhBCXnOjfEvs31bZCu1YoqLBvasC2Xsn0fcb3bWZihK
	 lKiuwNR6/MHlm+MaFkSCpuh9Onr+QOYFDA8YuodWaq+ovVKLNsOmt48m7G66DAM67Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=i67pxYqfO8edDQud2hAvZLKTau4hg816n3gjIkxPYsk=;
	b=k7ci0WtQfxO3NvvtQbIwcT/X67875nvX8OcRWEm69v//CljcPWjP3wOco9QKhOj4hskI
	 r/Xq6cOfBWrK9A+8OlGSDwGLhZR/j6DKNd9B42/qqRa7Ok/t+duenb4pF0ghKLLL2J70I
	 X9d0DkhQma16nvUbtGtWSW3+AdSVFS7sG7cJp6t0HAlf9iY/5psQ9nSJyWx2mRUH4J1et
	 PNdWSsT2AkC3FnswH8klMk9ldhYqre90mHbvSSYmGaaERl4/OovMun6yMnqYbfGsLVo/f
	 QVBoRQr/u20RZ87qfrXFW0hN31ohVgAIfqFl/8Iecvnc+GGq7g1dnAktWQLAyjfFilw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WH3i10Rz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C281E606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 17:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C281E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WH3i10Rz
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db3a48dc6so12932755d50.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 09:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059917; cv=none;
        d=google.com; s=arc-20260327;
        b=AudwQFiD/tG+AIKpoIkuWHxSwavBUQwrWFGd16UVEvXbPfAk9h8ywxVeNXbssL5ufb
         AfeUERuMYsVg0y+kWSzRL93/z0nSF/u97AICC84dLtPpoVA/bawX+J5L6KBIqejk8i/M
         1rkBQB26KVZoR5qmqhFU/YhL8u70OCoBM/Z4auoZZvHvmA4DB5oe4FnWjnxrdqcREJ/v
         0+47MaARga52M/vjG6UeyFC/RzqtkctBTsLpjG9uD4gt6OwOqvbXPj00YCvK2XHUmJ4l
         XQ0hBCBA+AW7krie7GvXRiyHJD5SH+o0Sh3sWZYFTD2o84aJ/F5QrkrQjLlLXiqfDnYS
         G2ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i67pxYqfO8edDQud2hAvZLKTau4hg816n3gjIkxPYsk=;
        fh=+j0hPdqItX2LMFCIxO596QP7Rx7Ueq0RSnkk97GbpwA=;
        b=O3+KGrOBNN+OycYxp+nyhrYZCKo2ia8xAL4nenDxOD4RJVc6gdBSP7cRCVtUY38Oq6
         TdAiPnr2x25IjRLcefmriM1TUah42q+0yroiHAz22lkqgx9t2GF8uCRUI3emu8hzlpXz
         Z1AhJ3XJzcnnOBSJyLOifQLWK7s++3u9zt8O057+FY/Loxyfch37xL6obSjN35olRVs1
         dL2plbLWVLdyctiPrIWKHK3lhKnE30at5mKb/D3Hg7tTDZ5tiuvhyj4A1tAdamrRoXl/
         Q55amWKrXJ6RCYKlE99RiswVqrRtAomZkYXMmEZCdlTVooIWHwJyFxe6J2Fn9XrmAe1O
         Lhyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059917; x=1796664717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i67pxYqfO8edDQud2hAvZLKTau4hg816n3gjIkxPYsk=;
        b=WH3i10Rzpif/z9Pkj0pBAB3+ryFaiS9xTamrosNj2Fzq2/78LH+SFfpzaufysTDCks
         bjiecIrF868g0FFqPesP955jFj21hJLHwFXwdPLtpnO9Lzk0RItnRjPdWVig/lWmc3dD
         4LQ3zF/EoQKBGR4ygTWBq0ETlabQhOE4CMB+kTyI8Czo0lkWyY1kFmIjCAhhCJWj4qRf
         5MNbJ+1Sv7DTTVIJ71zua5NTovshaC1RcU8t/mFx+eguLYzyZ2nPkQtQLgFkx5xVNFaL
         tbFtnAV2Wd6yHOiJ5AAwQnaDBbPgYWaLbpqaG+dyVhhMpDXHkhEz9W+pHi3J2NtXdIIA
         bAdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059917; x=1796664717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i67pxYqfO8edDQud2hAvZLKTau4hg816n3gjIkxPYsk=;
        b=G+K99T1I7qdsEXzqb8ktiQwcAoMTwHmiT48gDzrTxtSJPBgnxYBGnhh/9VLg1kndmf
         HN5RrJQbB7FrdYGqsnIIZzj5r8fuV2HiAI4E3AozH6NxGZbvTJ28TjLcLqC9NbOIIo04
         ROTpkXZsRIoD7lF68YPfo/wMe/QuXOzaCc+pCdaSdDb0vjFhc4cdVuVOSl6Sdain9mF/
         ELxp6AG+zEqIiH7HrXdoO63KAF5vjJkvgKK9GKWifkePNUr0OCkWe0VYSf0ERjjdE2Ba
         NarQn7tTZqsLpIGZvZx+TEx9MWJ7wftcFzEoC9q+kjj1TzeOzU3yVSZIkKEFdIe2bep+
         rM+w==
X-Gm-Message-State: APuU4Z+BNggwggm3wPRiqqLxKUmPuspGZTm0iEwLix9v/EAvv7VWFPbs
	+Rmq37Q8KhmfYGYV4ppKlB9TvmU5GxOcoqPchNX3TS7KOxBVhuhoa9QC7MpBFqRaEYG7wSxhwk+
	YSSFsrEgl9BjZlcCXxWkRRhWzJcYo4CmS7bhENR4=
X-Gm-Gg: AZFdTZcfvaguhGjcUsTOidpK+aeRxjQ8DKdU2X3xd5wSoyj4ewL8TYaLXwxmIJY2w3p
	o3VwNXEGXn4YRCw4YW1vhvJu6PnWYScFDZNiuov+aXdfTzqdxTz9RYLE4mAJrUNRVFnVxUYoXdG
	xBiYgm7yevnc8xYs3YDC5B99kdXId3M0p9UsRrEMw7IJaPPDKHeqW7J3wtd7EHzr6ahOwZ4rzFC
	IkO7aHHZKAJB57T/4G6bkDqhNSQYSJn2znvpNJfi6UG4VxgnBJ7wtcwFqi0HWzatP1/dppn2Fut
	qA6EOHHUbc/iX3McXf9sCzKQRYJPeH4JDA4JohXcGqZ66eXQbN/3UJeahWiAeztYOs30hiI2nsp
	DBSwrzoeuSjEe9FGsIk7VsK2ptIIEteN7wcLpkDjHWS4vjt6hUqzyVVAeKP8mwn2gQBD5TMQM5K
	MONwFezqf6XWtWzQOoYjrlBbCMFEZsweaIgf8jTaaiVXMe4TuhNpKMBV4l7gk=
X-Received: by 2002:a05:690e:4008:b0:67d:e36c:6bc8 with SMTP id
 956f58d0204a3-67df44c1825mr11567916d50.146.1796059916801; Mon, 30 Nov 2026
 09:31:56 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <VE1PR08MB5247BE2C05F27B1A2675FA25D5712@VE1PR08MB5247.eurprd08.prod.outlook.com>
 <6af5086b.afff5b00.2aa0c8.9b05@mx.google.com> <CABBYNZL=1cTSCt_3Nn4HoV62Tqq29Mxi2F73CGG+3hHpdEE-Pw@mail.gmail.com>
 <AM0PR08MB5236476D29AE5CDA369BD6CFD5702@AM0PR08MB5236.eurprd08.prod.outlook.com>
In-Reply-To: <AM0PR08MB5236476D29AE5CDA369BD6CFD5702@AM0PR08MB5236.eurprd08.prod.outlook.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 12:31:45 -0500
X-Gm-Features: Aa3M54r2qUl6hnlrqNdrpHLd2ffXPVh3DuAmFT0pMscRVkw4zKtxVj9swNESri0
Message-ID: <CABBYNZLykm9biYUZeM-doDtJKnizH+MAsy1xxkLTTmZRdLHJCA@mail.gmail.com>
Subject: Re: Bluetooth: btusb: Wait for setup to finish before system sleep
To: Jens Willmer <info@jwillmer.de>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

On Thu, Nov 12, 2026 at 5:35=E2=80=AFPM Jens Willmer <info@jwillmer.de> wro=
te:
>
> Hi Luiz,
>
> On Thu, Nov 12, 2026 at 14:25 -0500, Luiz Augusto von Dentz wrote:
> > Sashiko flagged some problems with these changes:
> >
> > https://sashiko.dev/#/patchset/VE1PR08MB5247BE2C05F27B1A2675FA25D5712%4=
0VE1PR08MB5247.eurprd08.prod.outlook.com
>
> thanks for the pointer. I went through the report.
>
> 1) Circular locking with dev->mutex (Medium)
>
> The two device locks in the reported chain are different mutexes:
> btusb_probe()/btusb_disconnect() run under the lock of the main
> interface (data->intf), while btusb_mtk_claim_iso_intf() takes the lock
> of btmtk_data->isopkt_intf. For a deadlock, a task would have to hold
> the ISO interface lock while it waits for pm_chain_head.rwsem. In btusb
> that would be probe or disconnect running for the ISO interface during
> setup:
>
> - btusb_disconnect() returns early there, because the interface is not
>   claimed yet and has no intfdata.
> - btusb_probe() would have to get past the endpoint checks for
>   interface 2. I do not have MediaTek hardware, so I could not confirm
>   that it never does.
>
> There is also no lockdep report to expect, since dev->mutex is set to
> novalidate in device_initialize().
>
> So I think this is a false positive, but I cannot test it on MediaTek.
> If you prefer to rule it out by design, I can send a v2 that drops the
> btusb notifier and does the flush_work(&hdev->power_on) in
> hci_suspend_notifier() before hci_suspend_dev(), as offered in the
> notes. Tell me which you prefer.
>
> 2) Use-after-free in btusb_bcm_set_diag() (Critical)
>
> As the report says, this is not introduced by this patch. I left it
> out of scope here.
>
> The GitLint failure is trailing whitespace in the notes below the
> "---" line, not in the commit message. It is fixed for a v2.

netdev sashiko found a couple more:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/VE1PR08MB5247BE2C05F27B=
1A2675FA25D5712%40VE1PR08MB5247.eurprd08.prod.outlook.com


--=20
Luiz Augusto von Dentz
