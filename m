Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711449;
	b=C9IuqF6TEnouExQZjyHF3Ao0QZH/n748TpHFpSnaa7vMbKxd7yGtFkIOg6X7U66jytvG
	 AkMtwPWScy8gQoeIxyd9bQG6DUvfyyUuOOFePmNvdTw3Np+Ph43Pt33mdL+3/BxUWq/39
	 PAqbLUsfcI0PqlBz1fz3pw6f3TL5CpaMIwcx+O53jvAct1pPxBpoOdU1ZUn/5f53V2poy
	 M536POdtnoQH9i4FyuYHN1KgFbzP/Y6625lyMQzrOLNDulI4sVYhwo8yhhon3cATlFRsz
	 OsksynsoRrLMkhZykz0ki9HTdeCmQ4M73FkVdte3+MrLPpVwOJ6Xb0EYxxowE+i/cVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
	b=vZvOl+8Gf5shUGhjdSxiK8RYOkGQbvL20kR1XF6ibSbvf90AIibjSvPHIRx9hzlVpVB1
	 FEhuzxSJiGj/9peyzoTBG2gdZRMdWPZ4MPwA6K7KgJiBHKWlnAwgsfIh7pdzKXFagCMA+
	 IgXu88Xhsg/knKufM+rdoF62Mo/1XJcJXCfR18pHYHWpu6XgKd9SEI0GOhtCGdCphMBVQ
	 h6uqTY5ch0qzuGam88Gv5mcyQAT/fhKwLLZiSer3z9WY9WAS3E7s/mgFwLBasl57TCCM3
	 oXIYaHCv2LRPe1BgTRSz1ENCc1DqR7yIFy6TEmeizoDMnmGwbEZHSj5rwHLR3IyPADA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wd8hx4Sw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF110606A33C
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 06:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF110606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wd8hx4Sw
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f0253fb411so1069940e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 22:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711448; cv=none;
        d=google.com; s=arc-20260327;
        b=qY4TmuXrtKp7v4sYkp1T1MMlGWkWcD0N6GvgxymRnuRWkAiDgOuhLU5+C373X6geZK
         XOIZovZIm7LmUNfCQZXWz8JeP/Q4DJBsEaVmqVTO1hORIc+8wr9grIWJXRcMLXBVo09S
         0P6fWQpV+dykW9z59W1PD5jOH7aAqR/XvHo+Nn9EcO+dYaXnfn5KZ4XEf3EqQeqZ7WRf
         nMUUu6jPlIgssV8NELqkkCoBATs8R3FAen6gWAsE5WQ9eDHc+Orb+LXrsuyOg/tZKI3/
         NAD0Be2COfqpaSWA05dESlsUjHlBPa1JZZKdEaE4ZkhNWGchI4Iu4gp1e+Z0ZYkVki7q
         TSQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        fh=3p95MHskNBtlCHnXtKqf+xkclKDHLvF5au6uhKlk5p0=;
        b=FGfo/1owwNccYFcRpxrhzJXs14FCme4j8AygASysc9WODUQvDGM4ZMJM51imOzgkSw
         Q473D39xnPPCYEgwpiH3dpM6heFNUY3TqxYvZsOOUHa3q+/qD1rn+0nK/Q9YxR83fD+W
         NjFxdXot41cyEYUEoXvPTISkeJUVzT8GJ0uNUH4TpWedX/oFMoLEBTJL7G0kxuxm4zTb
         xfSjDuc64GFpqa7qI75sLXi1p37TX9zDybgINTvpGtIg7TtSX3s/U9TUMPKWY7v6BV6i
         jHFtLanIGCqET/uMHJymbXPHvFPUwZGaCh49HUKjMWtAKYtehusc9v3fdfvXsnDjjWhF
         Cv6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711448; x=1797316248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=Wd8hx4SwzRMdSuG2lNdAmlQPPaE/YtkJj786I5KaoQL5+1hX3bgHl/f6GcfekzHifQ
         mIgAJBZkZpHrg2abYsVnj6iYrfq7gizmz6k9KuDmJaEB6f2MfGYBlMoToibgq39z8A2u
         lJOHE90RZbjqpmjacp/LsdbryDZ8nSrAPNXRh4N9FZ2uwczh6Q8ImEY76EpmPNK1gI7Y
         mVWhLsst3JWhhcF951TKSiiE7v2on/Zb/qmUJEoj92nMhzTqOfzsCJ+nOOJugw8FVgim
         t2+PsWMJhE8SlVMm+XqHQZG3tIZjl0SCUnwDxLDfw0LuShKe37AeJ7J930J3r84+Te+i
         MtQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711448; x=1797316248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=Rx9fKtVcf0/SblK1P8/iUTFzDWqRslSngwhVACf3jRsaUHfkrlnsEkHdD3YGhTVfFp
         pQCqCT5usi8U8sq6TecPrVwQlvIVJwNkI6odniiS/N01S+1ZTOzrA++YtnHU3Mi6mLJy
         vBGAFcbaTy9sRjBHI1XVs+vJAFHvQM8bB0vi33eQyag7+dcvL3Xm1hJtZZ8M91EBPkqF
         Pz5zG+4kYOQPlIMrrTwwYxc2iEL0cU56zjRS7V2zqHwEpclEize0+tHLWU6+uZS52aGC
         aN4ilm2itsw69NC+J+jKsawGkQfAaAwXNDzy2aroQ5lhd8l3PyuETuh9gTwb8LZgG2BX
         LzxA==
X-Forwarded-Encrypted: i=1; AL+hErEfBUqn+5bCvZMdFWIx/+7c+rLsxpJsPxJLlO+JTInwYcLwWeJvToA97T1IsqUwk6TJ6Melvpq8e7iDRUOUkdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/Wm7fD2M+equc3979+xZf7jhEzUlc1yb864BPXi4w9u9sLQ4G
	vev+DFpRN0ok0j1D9hHN+G6V37s+Z8EOYLtv22dvr0J2EeRlOofBFikrwgPQCExR//RY28eOYfp
	VHVdULDF9vWxycKxS4SMVVFvQGBjYJSQ=
X-Gm-Gg: AZFdTZeSxpMQcwFVKMiogjUjhAN3J8PaDFeo/Fr2m1/D7SOo2YV8y4TiXUemgL980C5
	c5WEm1HSFYh2g1UCDGbztm+Z2b/kt3xGNlMzHhcrnzBuGZrp9ROzZtWMks2YZj0jiVgHRuGBK5q
	qEi9f3kK4KqNGh3cpqmztm+GrNz7iGiZzSfu/4jMzCqsBEImGtWcM8FDLjt4XIuzRppLVZZcgE2
	a2pD4bdVQClk53BhPO2gR+T8nKuFtgMRbD1qgMCFUDN1vgejZyz/S4SXG+gKEWosEeZzH4DkwJX
	O1eH5Qz5ur/7puT8rwfwuHHYUSwQVcn7bXz4uN0+8uhRI6wGX2kWRuMq/nSUv6e4QwNKM+i0Pew
	NxuIrOPAfA7Ruw4fa9SQp1564/UGgWUT/AGNBbcetWI2QNoGlwWdkyVsJDsG3+DBycVBaRSDpzT
	zak9B5h1+91jZUhCTOHfHMcvzl6xYMPiEJF+G1axQUdfXE4fH7dSpZIKP6IcPsSRlmebiCP/O2o
	5xQZcRi1N9WtilSi9zAUwcfwTbygYY=
X-Received: by 2002:a05:6122:c9c:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f0452a7ebbmr2426918e0c.14.1796711446432; Mon, 07 Dec 2026
 22:30:46 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk> <2026120809-stubble-disloyal-f8c7@gregkh>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 23:30:35 -0700
X-Gm-Features: Aa3M54ogFNg04RELarvMFds4n8o15eY4qxNSdKRLr5VmeH1q-mSoboPSuLYzlTg
Message-ID: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > Hi,
> >
> > ttys have no way of being told that a single read or write shouldn't
> > block. IOCB_NOWAIT is never looked at, and the files don't set
> > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > io-wq or issues it inline once poll says the tty is ready, where it can
> > then sleep in io_uring_enter().
> >
> > Patches 1-2 are prep. The line discipline read and write ops get the
> > kiocb rather than the file, and the read op becomes an iov_iter based
> > one, which gets rid of the 64 byte bounce loop and the cookie
> > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > failing a nowait write with -EINTR because io_uring task work is
> > pending, and patch 6 adds a selftest for the io_uring case.
> >
> > One behavior change to note from patch 2: with VMIN above 64, a
> > non-canonical read no longer returns after the first 64 bytes.
>
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?

We run systems with configurations such as 3 uarts running at 12M baud.

Would this help with that sort of use case?

> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.
>
> Anyway, sashiko turned up a few issues, if you want to address them?
>
> thanks,
>
> greg k-h
>
