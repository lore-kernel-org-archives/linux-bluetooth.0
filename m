Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796754699;
	b=F1+mIqlBLk6AwQZ4wTmgyPeilbI8ewYbz20KlODGlADcu0YfrNVwsEDUPcASU3higlWF
	 P0ddCrVRMBiVS/FZJAbj9vXbLROOX2Epc4iCfj1w5jW2xpf8X8nMz5RA56bFjJAvzpSzI
	 2S46mSrRjjY3ywKeq5hy09wms53L0oFcmsnPE0v2aEW7/7NGBbbBnI6zwyZTxMj+ijJz7
	 L2ONvpjixhRSjFkBtsDAShE63VH+IOaP/xRKfdiHe3XS2dTGwdNGmskL8Ilr0mZ/JoCRg
	 ysLdH3+wMC/7N/c2/hHZCvKWCaWJ65lmahF6SzyRRg8C1iggRVZzVQ6zB4X1iq9A0Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
	b=xkZNF4GLDto8MZGNig/G1dV1yFcAimXTUN2utl8cVbH4ozE4AlAalScTnATscZBWyS+M
	 RxkxKsejbQ5278YVXn3oAqwWL2N9GXkZzQLQaj6XR2K+YzhCv+nweu5fVkfizmHqdQGZu
	 U7pYTyaz9IB849i/75wYC/ZMrRjwXXfdye0qewAmp4j0YNU1qZ0RMfOo8EXIhYB9YUoeV
	 +LmcB36K/44wd+fP2ld9SfchLdQv6U3YAjoxwsOrMiPWT3cKtS1jnEnAm642BUoVEC8Ke
	 EWwlvpaAkWHs6BCb+hy4Iidkj6DcYMMaB5frZUjXaW1sVLdY5ZPpoYrMSmw+GqMnY/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+;
	arc=fail smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E24606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e1babd683so24849241.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 10:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754698; cv=none;
        d=google.com; s=arc-20260327;
        b=FxB2XfLigpyW0oOIvd+PXu0zUkpQAoFtO2b8g0gtaVpqvCLIJf1lwy/Ig0jNs/9UiJ
         gHR1yq7libJWdvBbAsMZdUllkPQdicgW+iglKqtF72WCiTPdDCdNdKlbmqW/gGuNNJWt
         +Xjwxj7H592UwfZUBfFCYCMKxmjwEWhOZcDURMJeN9aHIW6du6wbUCqwJ8sQMQCJeWqh
         u4cfg8eQDMfh1vahQ8f4pmprgX1435HXLPVq26ErlrF87gDmK2GFNM8U0DcUvtshXdKs
         J8CHxdUe2NT1enOpH2t3IopZV67HNODydVyyIrUBMMpBaTRrNJshSKlgJeGcEyB4yM93
         T+kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        fh=otm1FhVNBX/jMZzhJs8dWXHlYtssa5foyYqICNzG+uk=;
        b=bLn8vas5mbRFVNcreGpU68PCb8gEwPFK+QFcbR54gOlPnfbhFL0jwj6dsNr+2hLkj3
         UAJu7qqssH9aM9A0Q/CvIGCUENy9Mi8Ufuwm0JgnZ21hz8KlQgmXdz0KynwuoP7kKBti
         k/c8qEvzYnVri0qM9DFhnAWsVDdAbqIoVdWCJ8befkynFTfqFqC7HYD9gs5p1mZ/cSJt
         NyCDr5clCecreTTJadxsfx4FeI5caGdWgBchRwZaYmUmJNIktAbUOhbdGaQ7KZNs50WF
         t+e/lafWOBfeSOfoBuPdok6JTim6UiPJi7jLkLEG1P2wp1D632tiJivEVYoo5gooKoNL
         29Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754698; x=1797359498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=hMhnRgW+cVT3SOMgOTZp73cy+dNeRkFKHluxwA608euM6gfkM8GDYbDV4o9XDeQAyc
         lI76xclnaWJdbDN+9dwIbRffW6o/bVqJCJ1x+7220sTZX4Z3b8u27QNPK3yDuRToeEio
         NesAn8U14n/qpLygxszHJWEDgxaZbZectaCz5qpgpUHEf2ZR+Cwj+TSEboQAmskc1+xt
         l87J5fDmINgsKLP+QrCZOGWbrX+D2Qn+PSpr5FUkRMCtWBGN285LIA91IG0cAWbQhjE6
         ecUyyc8dZPHrFTiJ9uwrz1L3AzDGnH9v3hbuZ2lKaVboChEqWCOna5unPxUCf4mdEFjW
         cVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754698; x=1797359498;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=QhAOXs8mHyBivCWBlIgVqnGcV/a88IHT5KmhcdGu6MQQBaDCMe+JBsk8nwjcIIB8Ow
         d4Z9WNSsFuz+yPX8LV+rTyNCdZmgjz9njrAd5eTlo2oHjuJ2zBCrPjPBtVUYubM8IUU3
         mc9XnRO1LXxvHnVj2qdsQwVnXeDYJiqec/D+H4u7Cz0S+07aOFf/rtKHFCpoWfSWfTCB
         d5E5hLejoWm5lCiVbHCfglj0GbQwTTLbZSGTMXUU9DMNNKXqQH6+cNHqPoe+X70Lky46
         mhWiO7/mp+4GbFMHMq3bxrgTwmKm9Cz3/vMH6YsI8A9yjF+LFNn65LubZPZRc5frQNhi
         ZCuw==
X-Forwarded-Encrypted: i=1; AL+hErFzrZ3i6qK9Jz9fpcSl3mNNVz3Pi4QnunyxA9wuFho/zF4NPgSk61U4JdBgb4xSE4A7xfsXk+29vLym8KHxFxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdiudT5Jhp1hHsqUZX/CRtdR8GcLg089vihJf10uMIMypEbKkj
	FMn8mF2yErEWYINSf6Sr2FYezhuRPJTfNG1oYZmMbuU49HwdRaM+30RLSkTvoeXKS8rykLzNZ5S
	gpIE07WlfSu9dnp451qJ+tPwDYKtRML4=
X-Gm-Gg: AZFdTZcbKJfIfjQoXDtmZYVlBT8Z6bkKmfzo0Uqco4m8e0hTCSG0VaQCFnZn7oh8BR/
	v1Wm5E4H2hwuNs400We1jZ0IJwsj4tymCVMY2qxWBwd9f4AYZUXqzzek/syvNj6Cl8V75jR9fgV
	/9/aNYkTQCCNdY1C2pZNQTUtjLFrniZOfEHraDoZaqBln53xVKKzYKM7EFofB0baG2H5gumDX9S
	fpA4DnOMbFJCPMzs0wkqgkoi6/KDS/b+WyMte17AlWfVCBBxkZhJc7L1N1MqCN3mXGO1Kj4+SWb
	E8+FAe/pJ0qDEWS6RELoa/P6SCmER3A6oV72ArgIMA3dPyCeroFO54AWFMWU87422Ho3lpKqTz9
	QA55j5onS9975lZOlrAswqzxoFssivleiuKMlliDR5QjL+tmnlldK/5gI3yzgow2QRUxTShzuz9
	CR4xQ7UiVwxtPbteujesmniP5qR679qUY8NqwIzNQGPEjLboftdDDiMunf2uQJToUxqWvpCBbwV
	0ZNoItkBM3pPqtVctlCS02PFOvb6Dg=
X-Received: by 2002:a05:6102:6cf:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7db48ac8f3cmr61428137.5.1796754697899; Tue, 08 Dec 2026
 10:31:37 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 11:31:26 -0700
X-Gm-Features: Aa3M54pwP_ChFYes77yYFEyJHk8oNUU3pSOo_jtcQSuOnecEE-Cx7FAOnOjtRnQ
Message-ID: <CADvTj4o=rWqqEg4Kn8muLfXRkX4ECsNqRgRczunuG0NvhAUF6g@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>, 
	Christian Brauner <brauner@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it ca=
n
> >> then sleep in io_uring_enter().
> >>
> >> Patches 1-2 are prep. The line discipline read and write ops get the
> >> kiocb rather than the file, and the read op becomes an iov_iter based
> >> one, which gets rid of the 64 byte bounce loop and the cookie
> >> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> >> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> >> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> >> failing a nowait write with -EINTR because io_uring task work is
> >> pending, and patch 6 adds a selftest for the io_uring case.
> >>
> >> One behavior change to note from patch 2: with VMIN above 64, a
> >> non-canonical read no longer returns after the first 64 bytes.
> >
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connection=
s
> > that they care about the overhead of a normal read/write?
> >
> > Ok, as I write this, I guess cell modems would care as that's how cpus
> > are tied to them for network data, but even then, the overall speeds
> > seem quite low to require io_uring.
>
> The goal is not specifically to use io_uring for tty connections, it's
> to ensure that the kernel drivers are sane and predictable and allow the
> use of proper nonblocking IO for any device type, really. We have a long
> history of shitty and unreliable nonblock semantics, and let's not get
> into the historical mistake that is O_NONBLOCK!
>
> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

One rather common issue I've run into is that uart TX doesn't have
a good way to provide frame separation, we can kind of hack around
this issue in userspace but it's not ideal so I had prototyped using
io_uring to allow submission of multiple opaque frames:
https://lore.kernel.org/all/20261208-submit-serial-framed-tx-v1-v1-0-07c775=
4dbdee@gmail.com/T/

>
> I sent out 11 short series for this, with the hopes of closing all of
> these gaps once and for all.
>
> > Anyway, sashiko turned up a few issues, if you want to address them?
>
> For sure, I'll take a look at them.
>
> --
> Jens Axboe
>
