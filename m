Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713419;
	b=Q61DeEh566FFQ5XBDwsDwVqB4k3KcbbDMjo1nbagNq6zCseQ1vpM2cLc6VevfMmJtBVw
	 p/xV0fBLCrnx1H9ApDlWlqMZJUkYxrMqk9uG7sRj9EQWVK/17uDrT5Q6lK5NBA5Gwl5Ql
	 cfc9YZN7zWlsIg8n/y+VZZvVWR7akbrhPOq7HaWoAEBnttuZLdRaMMTM0JPuhNi2sYEi7
	 63bqXTEdvIyU4x+WfZ4SA4tfsP+ypcMohtLUGyXXK7QwKOGXxFysJd9YRCabqmi2gnecx
	 Fi211NWo+vxluNHrsNncCn4FKgNYWg59bXguUarUUINWxHPMm0pTjwt1k66X5N0nGXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
	b=UKR57lK5H6Uuk4K7nCTurnLxKSFF2+/oeFfFzBBlOgWDav1KAyW/bNTS7JW5wIEL+oJB
	 bCSc0W3GaucXb1ahRtm2azLAuycQmPsl22q5ylTWaoslLaSVn4ze+CCIze7DG24g0hroS
	 0otM7iksF+J0Qq66BSSoN9//zcWL7pTyzGtHQEi+rujxgNWePHhKBwiYVQ0RohLwP/6z/
	 S16fmEY1XzIyvRZSKIP0J7TCE9iJ6KjpqQ8WMPDvCCFLxT3Aztbf6T1wv3CZHXHQW/6tz
	 fsdcdYQ1PB13fussjVKqD6JB3QhXgHy4BA/arKN8FC3S3+fs26rx6d1mZ+o5FfQ4lmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAED606A333
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso2324247241.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 23:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713418; cv=none;
        d=google.com; s=arc-20260327;
        b=Qp8oUukgxmDVXgr94u3Qt08/L68AMp/03rFJHgALLr3g0NxiHfh0wvSpNGhGGnkEdJ
         9rFHRSbIR10sMKGtZIF/se+OJ3oOCeTJUs4AVAjzIJ1k5wRXhJ2xWMPnFopipcr4q/tF
         t/7V7Q/vtIUsTGERCo1GZB1N1763eZd4b4ms8Hr6Mk4nRS6HYxkXt54CPfQzX5INNDDl
         NsHG4GlhmJUqtra/aY63vZkoLgRJgcKaxsZAlgFIIXsX0g+ATscBSZZNp8/3nwwYzgeN
         P0K0hbkQWl71DsHspx6BVTGeXE+njuTOWX7d9PA2959Psy0px2z2IWNS8XjvnHnj36BR
         ghBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        fh=V0fRh8rvOEUEuorY7DmQ9/R0i9LKF2ebJjB39Vo9fRA=;
        b=HZrjQLF7eGevJDUD16hVVXqVUHKgOVpzrQyRavSNDOFucaU9/SZsf7jp491aaI+AIv
         5bVV2WpNXY7GL4W2W9glI9X8hxYlhcST4lHOyHR8ql3Dq2UPBaNunivLeACSLtHQGWQV
         +qyAoxmTvRXDiESfXnqW32cfP4di9U+JIVFPXdfLdzDP01Z0mMqOll3z8TZpvatLMPcj
         1h71jlyJX5vZN2ZpOASrZi74rU9VPkVRaC743lVt0rzsSwbpT9ANpI1TympQ2UH+kz7h
         Qa0RSfgZ4djFItsg5u9NA0E5JbhAnWJKtvRs6XL7ZMmzm5Ir9f1AtCwpdsqIM8roycYx
         MTdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713418; x=1797318218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=nbefjB+SbDOT1GAmfYL2m7oGMDrGdJGistV88WO1ImrTKFDxnMkt1nZKhPTIdyjZ0P
         V312djjVarGUHXCZSvRG1CALPVCCMAZ8sbJ/2p8cu+LPxI6ewKiAnW+wMUcWQ4lrPOTp
         UYFBwYVYLR1jq6A6yIyE+wZA8oxbAjd7jNC3kVQjjrtec8OZQPeyi+rUn6XVJOyLxDk+
         DMjrhIaMO2yGVDecL3zvuko993n+VEAymGzRFkwtRAR+mOVins3bMZD+Cg/tjGeZcAcg
         g0Gq4tnG118TJUMb7h4u+kmXqxv8JkYqP6FJ7KyJSgBZ4fvx3ugAqzg7IWxsMMJKI+dD
         yKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713418; x=1797318218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=KcfGo+e5cKhKWvsiQ6Ukxu/XtApH05E2/lYRRqtJlRrGKCjysVgCg7+dgqukJly79p
         1Wt6H3yHJEVqfKLpbvSpGxQSYhMt3qVvNeSlob38sZe3zBmDeYMDqTEND0ZEfgRl+fxz
         BW7jaGDEOHKl8T102v7sd5eDaziIozcfhdDTeAEajE9PVOJlf4Rp66fuHuSlU39s/pfX
         JbPvEYNRL4b0MBAXTfsM1l8gyAtM7hX8nMrcTbGkXGFOaX7qE8Th65qqgeOchg8S4pHk
         p3QD7PuC04A0Sh/6hJ5cC0fiRdmWQmnGIUCJZtc15JcgzAB24xOiXo2ucqNiWawc5Fei
         Lopw==
X-Forwarded-Encrypted: i=1; AL+hErE+hnwahdnoCBUWaFXCoMvI8YekjJmGmqTn/9qi9/wydKcNErwcaom1qRaXwuDG44lhlRwhIHUj/DbJfL/e95s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHArYfWqWPbzbcO0BXQZwXn00z46UuYMVj2Wk307as30A3b6of
	MgG5l/qzORAoS7wbKtfPrpjA3lqxV5g2QbNTPKX6Wzms3CUualN38Xgn+1L4tWDsfwqGbZ2Vy1z
	jJ34Co7fHyDApF6u5oEdS07XuzZDbVRc=
X-Gm-Gg: AZFdTZfA+UG7GhWGtRElsIgu02q2lx+3IuNAMBBU5s36SJMCDqk80/hUTzGEbOZIwtF
	VqZbJvbITtLGgNaZ8KamFV/jjBaZ/ZQ6fHEVRqT0F3z8cjksDrWL50Jd2qu3cdsbmbNwZBZcu/l
	/3L5IIW7Pr0MjJF37EQENK5ihWUA0t8Sx3WKk2XZXpbBwXBEV+kzWtVBttp+oJbkd27TrUVhJ+6
	e+ytSsmec+89E4aw34yf6k4sdjjISk0pfATkIP7S1+dThPfNNhES2WNFe+8WoSPg6rZMbdMoM5P
	JiUf7I0B8wwbQJ7wa0I82u5lCBmxI60RpdwD6YMLPbX59lvd2voKZ4pH/rEIUKUZJVtEVpMNnU8
	GLOoW6U3AXlKonZukGJFlcY3YlUiRNAEZx9F5FtbMD33xDwEA8GciHbGDKeullV6b994C3x+IhU
	VnF42F6eGiITGDsnIOqjS1MPOaTQhM19UqL9jHNyH+PDjxPQ3Gom9Xeebq8X3ScuT4Tr/KpK5cr
	En3swzKNzquVomT0A8Jga6sHfc1PR8=
X-Received: by 2002:a05:6102:54a4:b0:7db:385e:c68 with SMTP id
 ada2fe7eead31-7db385e1d2cmr822749137.14.1796713417681; Mon, 07 Dec 2026
 23:03:37 -0800 (PST)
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
 <2026120809-stubble-disloyal-f8c7@gregkh> <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
In-Reply-To: <2026120814-veggie-reactor-9c49@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 00:03:26 -0700
X-Gm-Features: Aa3M54oUYgZuaYtmj9qcZXZtHJA4XHDmDNx8eNd_8LyK-IfozMxlaP01DjuNB3E
Message-ID: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > Hi,
> > > >
> > > > ttys have no way of being told that a single read or write shouldn'=
t
> > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO =
to
> > > > io-wq or issues it inline once poll says the tty is ready, where it=
 can
> > > > then sleep in io_uring_enter().
> > > >
> > > > Patches 1-2 are prep. The line discipline read and write ops get th=
e
> > > > kiocb rather than the file, and the read op becomes an iov_iter bas=
ed
> > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hd=
lc
> > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() fro=
m
> > > > failing a nowait write with -EINTR because io_uring task work is
> > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > >
> > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > non-canonical read no longer returns after the first 64 bytes.
> > >
> > > So the goal here is to use io_uring for tty connections?  While that =
is
> > > cool, who actually needs this?  Are people doing lots of tty connecti=
ons
> > > that they care about the overhead of a normal read/write?
> >
> > We run systems with configurations such as 3 uarts running at 12M baud.
> >
> > Would this help with that sort of use case?
>
> Are you seeing latencies or problems running at that rate today?  That
> doesn't seem very "high speed" compared to storage i/o rates these days.

I'm not sure about latency since our use case is not particularly latency
sensitive in general, however we have seen a lot of issues with RX buffer
overruns that are non-trivial to handle due to the relatively high RX rates=
.

We're trying to move to DMA driven RX but I haven't come up with a
reliable way to do that since the DMA engine on our SoC appears to
require dynamic descriptor resizing to handle more than 1 UART at
12M baud.

This is tricky since our sunxi h616's dmaengine can stall with DMA
descriptors above size 1 if say there's only 1 byte received over uart
before a response is expected. The issue is that the dmaengine's speed
limits are tied more with descriptor count than bytes being transferred
so we need to dynamically scale the descriptor size up when the FIFO's
have a substantial backlog. I've prototyped something along these lines
but have not managed to make it fully reliable.

Not to mention it's way too easy to run into interrupt storms as well so
a hybrid irq poll strategy also seems to be needed to deal with that.

I'm not sure if this is the best way of handling this but I've essentially
tried using FIFO threshold triggered interrupts to dynamically resize
dma descriptors, this kind of works but the logic is super complicated.

I did find a ton of UART bugs in the process of trying to make this work
reliably so I've been sending in patches fixing those initially.

>
> thanks,
>
> greg k-h
