Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841327;
	b=HXa2us5tanG2VB/XyKi5vTyL9iS5lfyNdaKdB4VWaGtJh698u9lThXr+nopI8CSCywVl
	 DsYzoZ6pYnkbHKgIcZAzhvrjH4rAFwTKFTd8WFLuUqZAS3EOl+hAPhNhl+tBi2lv/8FCP
	 zHVeYFywXdX6jNeUfzx8iKgRMGXWNMvyhTfg+QNAWkS+dpxv4q2ATfUs2vSx7oRHmBU4d
	 B/udwMklaF4g5g8o+Zr5FxCxEdzZfCoF+FuBYkFNJYQrqfUyXjuAx4g2S1OVyGoZqkd0h
	 tqhnW5mq8lujXt6U8WfCG0hJAuBYmuJFHrDq60MzmVB4StctISfssNM+VwRC4Noz1Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
	b=G25EwnzFrXipCVFopndXoTpsahcyfBxLoPGAtmcIaNApqrTCEYJjhbEWe6a1kl1/2hLb
	 uqc4lQ+rX2/7cCbx53oXiDNI6zr4/THpz4+kUj8LnQvrKPj9SUYSNLeGQFsRhpC6BT/B2
	 di1aqvbODANcD0bVPcqt5OQod4kppapTNck0r7xxDzq40rreMnvd+9RnZOwVMnp6opbJb
	 xLAPs4YIZqhDbYVpWL/ruauAb15zpiyQor5qy3OPkvt1BkYgjvaf7sPjwxUDdRY0S51dy
	 lNFOVg2D0XkEbSvQdtSuL5CYZ6AYWMK6s7DPrYTwZoZAD+INflVICt3Ko8a4O4m6d2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrDaNubL;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14D4606A33F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 18:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14D4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrDaNubL
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71bb0f27587so831065eaf.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 10:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841325; x=1797446125; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
        b=DrDaNubLjchtFQ/Q44EKYp402+aAIMPrhKsr1/yrdMp6c5lhnI4bKdOoEnKJYE8/Nw
         KGPtWPI75N4ww+jjRnGC9AlaIfPSLn7zJQ/52bhINuReljSm5ajV87vYEewN4+wAMuf1
         /WpUlU/1uk/1HDlJRBPX5RmY/4137VNeWXnGsC5kAkBltSiN+o8Qmsqbsscf9cmNNyaF
         FsDTEq2Cb4hGWBv3dsPdrX/1fMESGTHeDoc9TLoFLA0uDILT6OAsCKFvWiG2XNT7UZRm
         X8Wse5xpDLsG/4pMmpbNzLjlAPMxInd41bsAxK5zCXT4JbhsqXfPdVkQitmJFR9kupdu
         esnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841325; x=1797446125;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
        b=To8eNrTY2AHMfVvEGznwpSHmTE4RhUGcvRvfE6DiweChCjjIt8KW3FtOG33oYINWId
         02qb6BoVvTS6DgeXG0hNW3Zdv/yLn9vYcUsd6klDG0ifQmx8lAHo0YCWD2711eVvBHZW
         JiQ4HeZX8DgaNXFjs6DHUYJRlYSZcB2DUSHYv+ZYPQBxnvex8edH2xQfk4+H1tfs1GTy
         Kq/nOVVEcqoJxTfHMf3Aqh3qG+TWBDfeEss3gnfAnKl0wgcB/bTFDnyRVeSQz4R7jyDY
         0avweaZs5xGKvLaVHGk0cGab4JsyPzxot9qQqXij7bOwnrecWZYEb8oOA971M+sXZ/fp
         HOqQ==
X-Forwarded-Encrypted: i=1; AL+hErHBJ0xutEDlcRkbwLyVFvcTpjgg5G2Qy1dYPfwYrB9cLF47wKUH0yEtsjkAAInU+lmgt9ap2cFgKvaLnSwYvos=@vger.kernel.org
X-Gm-Message-State: APuU4Z83qF4iNKRo4fi55xzU2HXTc/Sh8PEWl9dYVKlBgNRr1Rf7SrFa
	Z6kJ0EfomCjKMmFSPcF8wTWu0IOqNr16aSgYrYeeK9Re3RsM+TFZ86ik3ewKDF1/uMw=
X-Gm-Gg: AZFdTZejnuwe+sKRN/i14D48Den9jde3EvvzhpvybTjlD7PNGXvsJBYGWHLnp9bH7Wm
	R1g+rrS8SeBYyQSDl8SPsqfj++doOUVWpmqS9GVPh+fHR0Gge9JYYOSUe3tKHSSt94TNOK0EOyU
	zXSHdhuFmZoqtWnqfAGqTYyTrt6ttLzbhcdr6lVFsOdHmE1qNjamhNGOrHve13OTTZ25knvuC6e
	MPXwd0/9hlTL8rp1F9vJmrgRE0SgwaVPTXFQ7xDSdq4ZslhhzL+W2ZGI4/fX1ymP4mkpU8R+T2U
	uXEUGKS+9QMmV3iRdif4pNjAXPnFDNs/mdiRBbjWCQ7ogRrZrYc95/+8RdPGRAnIQ6/05VzpohB
	kGB/rNXf+hYeWjCre0mloQHD8/mP1KzzRxIMM42JS1+kwfCo2gPCKfA8GKE4yYAKu4qF/8CrJti
	UmsD1/MZHyU4eyB7dpGy8A5QEdxEmPuRo9gBl2uMhUgsOaMcgZN8zQ6xL31DBJ4ETm4OsOZ6HcK
	DRdAaab/SbL3VhNGpGc26ma61f1twzLhu0gqLhcuDP1xR1KwVluJ+WHcnSeDkam5hh7RGWbxm8P
	OYt4J0tNJY+UZbY4kGtNNfqucu5v9JRnXF6K5Y6Bq8MBL6lB4pjMxGFJCX9fO7lQdvflyGGnohS
	cqsOqtcFp9EjutmeeUryHXjKS1aEZ2S7o2m6uH487GHj60Ak=
X-Received: by 2002:a05:6820:3398:20b0:71a:e6e4:553d with SMTP id 006d021491bc7-71c29b84c9dmr1992558eaf.69.1796841325224;
        Wed, 09 Dec 2026 10:35:25 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac68b6esm2974259eaf.4.2026.12.09.10.35.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Wed, 09 Dec 2026 11:35:22 -0700
Message-Id: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6DIBAFf8XsuTRADMae+h+NB8Clbm2wAaQ1h
 n+v2muPk8ybt0LEQBjhUq0QMFOkyW8gTxXYQfs7Muo3BsmlEpI3zE9vTYmltDDjrGqMEo22HLb
 BK6CjzxG7dT+Os3mgTXthNwaKaQrL8ZbF7v0NZ8E4Q2ucErWoW9deRwwen+d+hK6U8gUHLJm2t
 gAAAA==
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
 drivers/tty/n_tty.c                             | 226 +++++++++++-------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 +++------
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   4 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 296 ++++++++++++++++++++++++
 17 files changed, 538 insertions(+), 243 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

