Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292588;
	b=Iwf4OaIL9rmQFyzOobDhID34/gMBsPVcRzwqLpDazQzO3It/iDjG46ozc0ihD3hqT/OB
	 TMS8R+GO5XheVd8RYhuYVnRMY4YxhyFcDIXmUTPGmnBLK9eOQ/eKby2WYU/mg7GYFz/47
	 cO+7y5jxquLeS6Wsz4zRStnhU1vzNmavcLyDP5LQrBJm6xlGOJP/rNLBo8SFrb6R5YHOY
	 pmGmCB1l4wgAr8C7EGlZYUphGGw4/ioL35+VNwLrUkzFhCMnr+gbFIMs7e6TX3etwC+Kq
	 1evJTlbypQ3wdJT3uH/ohFX1bIw6zAkMn4fwjd2Ef0g6P5jpwHrA/GJKSXus5iTKXxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=votmjT/yWMjwsL+aJigGcohHH0Lqw0O47u1oaXioJJg=;
	b=c37qiledE+oxDPS7SHfHAJpgi48n8ipLEtXSnnSz4n7UrqdBUjXgbrMqpHQzhZ42NVTz
	 jT5AkXGMGsFupTCSRAe/v95p4TOT9dzi+DyElFCsm/0i8YqN4CoiL8PY9GdpNi4sEbpOS
	 tXGSd49nyWPfxT26KaNL7wubsV8qsBC1BSVpfZ0FNWyit2lp5U7cIysw4WekaIxCqlEPZ
	 kw8Q4oeOJ7lEfuTWMr0AeV0NbLjcy4ZvAOLiNUfhCizG3tko+5H1VjzmFNIFDwh2yePwy
	 qB81vdV2dmU4dgXKHiROJC4qIVPp4xzjAD7cudGLQTu/KXrabxRBJ61a+erYGH/ovMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yoHbNszF;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B026F606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 23:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B026F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yoHbNszF
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03920c477so1436715ad.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292587; x=1797897387; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=votmjT/yWMjwsL+aJigGcohHH0Lqw0O47u1oaXioJJg=;
        b=yoHbNszFHYJRstJZlfsA4JuI7aEc+dqFbm/YLfz7D++3RAUcdNXs6GMPQF1a1F9ZHP
         0fdxt1dWeAifOGk6WKFjnduziLs/PmYZ8hwyugm4zEM+RRu0qWWySu5jAqvt8yr4Gp3I
         AuHubM/K8cMfH6096NSwFgiV9L60SjczijMXinleOaoOGuH+KtW5idklvBmgoLn7CxPa
         TEJcc0r0m/GreVjpKah5ZMMJmE8wcKeOVY71XEo0zmF4ovWeSXRs5MtIXI4R8Q+hKbau
         YsJlKTbNkJVmNJ17fsfBw6cxWBP3zIkGq3UNPIES8zrSRXcueH9+nXgZCdy5KMA6NkN/
         QLaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292587; x=1797897387;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=votmjT/yWMjwsL+aJigGcohHH0Lqw0O47u1oaXioJJg=;
        b=D5Hmx0A0aWRJbZbDzhK0SU1xQox00DKITi7Dw3rl6478t1oeAM8GgUtaNlYT+XCxed
         SU/rdBmiWOtVs2bfRK61lQJ0nmMC0HJYrhURvYo+PA7GtS08MvR0VlvScHKq0DFsI5sw
         6M/Fpp1eK1YrFTcd8CMaoQwoWoiVPKw1AyRD9i+PFwjPWsjln8Bsjud3/gaJuVMzyT2P
         NZ4/cvnWfebqYSYzQrQvHfSaC0Ax9sR+a0mdhwUIxTTDIQK2aEI77osW7TmUG3cJZuFK
         8n3D3q1FYdYMR/DJjFHiiI8KPnWb/wLwcAyaHBHbOvg1w5IcA2FHnwCxPofsY+/pOYxA
         3tqA==
X-Forwarded-Encrypted: i=1; AL+hErFU/Dnlw9QJSmKRmoF7RG/OHuUfyErWuHb5UqRwnmNzobhQK7tTnnUwuZYsEu/z+VMJImN8Nca2ixoBkSmMV2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAz3Dz0EwciJecaVGSzJzeoMm5LQ8EZ3oWb3gidlD6CFEunNA5
	2GD134D2ZL0RE9AFtZxEKWjcYpygI95ViAx/wtznh97GBO7zRa96k5hF1o/OuQBcx9h3oLXRWNd
	9tHlMuu4=
X-Gm-Gg: AZFdTZefbCMzr4CW4uLaEO8syHcZOqqAIhpZ4We2j11xzMdkS1SuWw1NdpBbKEQjpAy
	aPOwXtPuDjYujdJa1/ZBQ9Gs06pfG3WbyKURAqP20uyqtorQ8JAsb4HsUrv6kVl5KZj0JVxHeOp
	lffkwkHjjWmDK5Z43ba1TqetOdBzFiV+GRavLrIVbaQhohNj6zbyEc4nT83saHM1x2oMNlYOqTE
	uHu79UCrr/tKfzYF7SAgNLn78aEwTjczpoQHOv+pgQVqmCT/qgnBVQW1cUCT9uNPfylX2elwEYC
	gko1WkFsEfb7kwADs6gx8o7uWxJy02qImXPrSSyqi7ppwvjll1L34Ix655Twp9EmpgToPPDQH1t
	g3Rv1zxJCXEmDILiGyJ8dRAokg2JpQ5KRFfR7JofAX0yyYs3xm3Gaus5KNUyHAHCqjeGAjhiSYl
	ktsI5B1/jC14JtroktqJcGvGM552wfUeBRYY4lqk8CVsmi+rPqm74EtQTiHjGIDAIWrBLebrYxy
	Q+txfJpjo2r5W9XlngcCrfCTd9AQnp450lel7dg7VZA5hLLKo3/IvZOP3wJlpcPJC4XP7352VSM
	do4vMsXADgTA3AKIirjsd61IDApFyauTqh5pUvXRgKliRQVh0AWrkkeU2uylG69Ud6EJQ6K1xNX
	OheQ9+jFhmtkts8t3vwKsm40ad5Vg/CyTjaDRrSJZrKb0Q0bh
X-Received: by 2002:a17:903:4b28:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f4a92d8b75mr63499265ad.46.1797292586813;
        Mon, 14 Dec 2026 15:56:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9d12sm380935ad.63.2026.12.14.15.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Mon, 14 Dec 2026 16:56:24 -0700
Message-Id: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ7CIBQFr2JYiwFKIHXlPYwLoB+LNdQAok3Tu
 wt1UxOXk7yZN6MIwUFEx92MAmQX3egLNPsdMr3yV8CuK4wYYYIyIrEfX8olnNKEtTVCakGlMgQ
 V4RHAuvcaO1++HJ/6BibVQl30LqYxTOtbpnX3N5wpJhiMtoJyylvbngYIHu6HbkA1nNlWbX9UV
 lSpmo5xw1XRt+qyLB/1DYc28QAAAA==
X-Change-ID: 20261207-nowait-tty-bfc67b617ac0
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-bluetooth@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

ttys have no way of being told that a single read or write shouldn't
block. IOCB_NOWAIT is never looked at, and the files don't set
FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
io-wq or issues it inline once poll says the tty is ready, where it can
then sleep in io_uring_enter().

Patches 1-2 are prep. The line discipline read and write ops get the
kiocb rather than the file, and the read op becomes an iov_iter based
one, which gets rid of the 64 byte bounce loop and the cookie
continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
failing a nowait write with -EINTR because io_uring task work is
pending, and patch 6 adds a selftest for the io_uring case.

One behavior change to note from patch 2: with VMIN above 64, a
non-canonical read no longer returns after the first 64 bytes.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v3:
- n_tty: track if the read took data out of the read buffer, rather
  than compare read_tail to where it started. A flush can reset it
  while termios_rwsem is dropped (Sashiko)
- n_tty: don't call n_tty_check_unthrottle() twice when a read is
  done (Sashiko)
- n_tty: only be on the wait queue while waiting for input, not for
  the copies to userspace (Sashiko)
- n_tty: IOCB_NOWAIT on a file that isn't O_NONBLOCK doesn't return
  less than VMIN with VTIME set either, it can't wait for the timer
  (Sashiko)
- n_tty: use wq_has_sleeper() for the wakeup when atomic_read_lock is
  dropped, and issue it for a packet mode status change or a closed
  other end as well (Sashiko)
- Issue a wakeup when a line discipline change is done, nonblocking
  I/O gets -EAGAIN while it's pending (Sashiko)
- Don't set FMODE_NOWAIT for the VT console, its write takes the
  console lock (Sashiko)
- selftest: the read with VMIN and VTIME must return all of VMIN
- Link to v2: https://patch.msgid.link/20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk

Changes in v2:
- n_tty: call n_tty_check_unthrottle() when the read is done, the loop
  doesn't get there if the read filled up (Sashiko)
- n_tty: return what was read if the input is flushed while
  termios_rwsem is dropped for a copy, rather than wait (Sashiko)
- n_tty: don't skip the pending input flush for IOCB_NOWAIT. poll does
  it anyway, and skipping it could return 0 with VMIN and VTIME both 0
  or lose the last pty output on close (Sashiko)
- n_tty: IOCB_NOWAIT on a file that isn't O_NONBLOCK doesn't return
  less than VMIN when VTIME is 0 (Sashiko)
- n_tty: wake waiters if input is left when atomic_read_lock is
  dropped (Sashiko)
- Reword the FMODE_NOWAIT commit message (Sashiko)
- selftest: add read_with_vmin, don't rely on a sleep in
  write_without_room, skip on -EACCES, use KHDR_INCLUDES (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk

---
Daan De Meyer (2):
      tty: n_tty: don't fail IOCB_NOWAIT writes on signals
      selftests/tty: test that io_uring doesn't sleep on a pty

Jens Axboe (4):
      tty: pass the kiocb to the line discipline read and write ops
      tty: turn the line discipline read op into a read_iter
      tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write
      tty: set FMODE_NOWAIT on tty files

 drivers/bluetooth/hci_ldisc.c                   |   7 +-
 drivers/input/serio/serport.c                   |  10 +-
 drivers/net/ppp/ppp_async.c                     |   6 +-
 drivers/net/ppp/ppp_synctty.c                   |   5 +-
 drivers/tty/n_gsm.c                             |  15 +-
 drivers/tty/n_hdlc.c                            |  60 ++---
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 258 ++++++++++++++-------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 +++------
 drivers/tty/tty_ldisc.c                         |   3 +
 drivers/tty/vt/vt.c                             |   3 +
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   4 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 296 ++++++++++++++++++++++++
 19 files changed, 569 insertions(+), 250 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

