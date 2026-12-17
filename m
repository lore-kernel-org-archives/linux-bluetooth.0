Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542257;
	b=Dcqkj8Al2ncYuTPp+EkxJzaKXVTSQLmbA9uwFkD/p4y2y0r5crrJrQ6MhTMhTWNZ9lS1
	 sXhyDwlu+wfNsAnl1f4E6zOnoOMGYWmslZYMU21dj8S0ki9Kh4vO2fqoSmIaOKM354IkH
	 hiMmxr14SmbCFriBjYlf2vFvLvdJR6zCpC5e6TLbNPseA6ucA7rzSYY5NdkgPfSZV9n5R
	 ehBuPU6USx6qIq/CF2UgKoqc5ACKF7ATcBn9JShh2YlUiL0T3qon9iSzlNiEOuR8c1btc
	 xvE0YZWyiPxIN9tso0XE0BgVk/EfDH1fZ8flQYy/ZXWdyLWrFM9okBDRvDbw6Z9UFXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ujqFHAVFbBL4NdPweGRwzF7yciDVCMJy4B6oaJpBpCo=;
	b=UN6+72u9axyRjtGztOfrQ6j+ZY81ADW5lLC4WKEtmmezuUVM8TGbjNQTjHFS8TMX6/d6
	 7/4DDJufcMCgg8gRs2epGzm4uMTLTLnD09DoL5ndzDObSPAsLv1tbgLF2I23wfZXPAD/M
	 rtLkovtQdHZdFhm7pwonIspDiUh7IAtPlgsdCp+BrWXNywN8gIf2O1KOjtqvQjbQiFkaZ
	 rg87r5RIKp0dUqfM1bXk/TEsxI92faRTxAwmde9YwfzfcDuiK2s/J8RkXKE2DRitIPrl6
	 tIuzOlEMJtw/o+RgJJvSCJTUYSqNppBrzQ2KkV8u/vaMExr5fyPZbocYPk4n8Hs7z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk6NXMkA;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A40606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A40606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk6NXMkA
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so697333eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542256; x=1798147056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujqFHAVFbBL4NdPweGRwzF7yciDVCMJy4B6oaJpBpCo=;
        b=Lk6NXMkACfEI2LyAckMkIV8NrUzURDEsWEx8VbAPAtPx/BHiaXiAcswy4niP+xVlj3
         APX4ctAUKjddo5i/B2SAV7VwQu5OUrpHM/PA6rwjfriKZ6+m+YoIlLf5AcvbDGjeGN97
         S7y30SQ1iaCKBr5W1MTTIamk9vR94nfS5noICkHxN9qaidzs5rcnKYZPySHJ9sBi7cib
         2gOaxM/4ZjT2xxIRqCCEoeUbWcWWz5Z72loBBldVbgkBpFtoGh1E4tjUhZnAmQnRTbZ9
         iGFFBBJOZpHdGhZK7N3EvTUmmJtOohx/6yRr2Me81a4BE2JoAmqOmi2w5ja8y0/02SYO
         risA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542256; x=1798147056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ujqFHAVFbBL4NdPweGRwzF7yciDVCMJy4B6oaJpBpCo=;
        b=VDa0UefGUrqsLlDlU88teY0vfY7b56qmZ5zV+jHuxXncrcrlNG/8ktp1eHAjWz3G4p
         +nXl4uKQJeg6Sr65ZoTUP4I0j9Gk7cVWaq16T9l3WTeFCnUEyZwDpYYyxKFn60Pm+uAP
         J0DuGC6Zrorf29S9NA37NudXJ7rkg4Yi6LOsfzPbYREB2IbbGVLz02b9UTE1OY2NaKD8
         vMHApXl828u/OC3Q9i8O+FsLqkVUXH5fGDFvuZhqxbmohAO1wk+nPfTiO5bsqfu4EZOp
         ojyYbfrQltPgS/k8dyc58tds9DuOWic3ixIuuv/Srmt/RKA+7Eq1OuDTp2ruOvDShSKn
         S/zA==
X-Gm-Message-State: AB4q+uE+D4rEKdm5S1AqfPXZZ2h87ik6DG3tDQpJhgZE2xvJ9MCn7rSc
	yOKss6oRJdnJw0z7kGJtWIgJoXjcrZQXJjMT6C1/LZdViFcbXYNi1yuH
X-Gm-Gg: AZFdTZeM68Uq3zW/g96BL9VRIWd/XDET5k+4B/gAvRNoWFT1gsLpGtDm3reE1dbccQ1
	/EiOR7l/Gm5h6/d8Vt/k4azd/1+kxPh20eh98oBQWzaVwOpeAG5dyaoEKG2SW7CEQTXqKIgq8Vt
	rA6liWSAc9I7VPZ9TqUJop34MCRD6KojGlorF2RquXQDcqEevRAZVbVLPL9Tuejz9yUz7S4ffQS
	BA+PrL9sKAT9vgYPpZbPltY5HO3K+KOjxMaLCdOMEDCRx2exOu+oc5QVtCoEnOk5oARWOW4WZmX
	s5dyg/tWELZz5DOGT3PJeMy5whiBkGdSYxUz2YzPrtTgPkTW70YmoN+/aIfRxjeTIFbjdAjJiY+
	hy8ICQmst57RkSxYvBCrZ4vK2viETPqKNwH4xCfzjPj689Ds7oe3TmC1GeW8T2pNfk7c7WUucPT
	k4060Wo+uS2+rbqV6XL0gErhocND48PqZiqPnK63QEHb0UyD+Lp+/hSxhjEM7US2jr1pe8ZHV0a
	WUOHGkTu6JDUza/b1v6poHxpm3tvWhwIz8GhqDDPHhTWLFjndFpQbFt+gb7+aOridfnc/+oRONk
	IZiuegBxr6wy2ER41hLGm/6WptTcCRaOxZNup3NrDZ92DQL1ZOTzBQUqhBmD38nidhXITE5TU+M
	u0FhEwdz4rnAGL/XIj3raLGetlruUne3GDHgwMWy8lK4Btg==
X-Received: by 2002:a05:7300:2d08:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38a725c88ffmr3707273eec.14.1797542256483;
        Thu, 17 Dec 2026 13:17:36 -0800 (PST)
Received: from elsa.tail30d8f3.ts.net ([2804:22a0:6629:3c00:b73a:1c88:ebf3:2484])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm4179113eec.29.2026.12.17.13.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:17:35 -0800 (PST)
From: =?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ernesto.salvetti@tambosi.tn.it
Subject: Re: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
Date: Thu, 17 Dec 2026 18:17:27 -0300
Message-ID: <20261217211727.1831891-1-gocoelho@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217210957.1804194-1-gocoelho@gmail.com>
References: <20261217210957.1804194-1-gocoelho@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The notes below were meant to go under the "---" of the patch and were
lost when I added my Signed-off-by. Sending them as a reply.

This is an alternative to patches 1/3 and 3/3 of the series "Bluetooth:
Fix LE on Barrot 33fa:0010 controllers" [1] for the scan hang. With the
LE Coded PHY left out the controller handles extended scanning, so
extended scanning, extended create connection and extended advertising
can stay enabled. It does not replace patch 2/3 of that series
(Controller Busy on LE Read Remote Used Features), which is a separate
problem that I did not look into.

Testing:
 - Build: bluetooth-next eaf13bbb92d9, x86_64 defconfig with BT and
   btusb as modules, gcc 13.3, W=1: no warnings for btusb_main.o.
 - Runtime: not tested on bluetooth-next. Tested on Ubuntu
   7.0.0-44-generic (based on v7.0.14) with btusb rebuilt from the
   distribution source plus this quirk. Before: a command timeout and a
   USB disconnect every ~4 seconds. After: no timeout and no disconnect
   in 30 minutes, discovery finds BR/EDR and LE devices, and a BR/EDR
   headset connects and records over HFP (mSBC).
   The module used for that test also carried an out-of-tree workaround
   for the Controller Busy problem mentioned above; it logs a warning
   when it acts and it never did.
 - Not tested: LE connections and pairing (no LE peripheral at hand),
   and 33fa:0012.

Tool use: the btmon and dmesg captures were taken on my hardware. An AI
coding assistant (Claude, Anthropic) analysed them, searched for earlier
reports, wrote the change and this text, and ran the build and
checkpatch.

[1] https://lore.kernel.org/linux-bluetooth/20261031-barrot-le-fixes-v1-v1-0-30e2089882bf@tambosi.tn.it
