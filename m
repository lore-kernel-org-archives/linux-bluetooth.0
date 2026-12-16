Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428310;
	b=CW68+Uq0Igv1tHkAciqN9werwu5Pler9rincp7W2AjQLrwvVzq3ps3f9otM5oVs3wbd5
	 hQRrBFPddf17NWnPiLJc3lBrTQoHXwjVZuc+vspEZfllb70EGXaVYKqeucYPGPi7faAg2
	 ymXZwasMM9wDb87VxZxaaJFKSwCLbyyVTTr4mV4HYMGTo/4TEsfe6e4pC8wlGDjrd7ON+
	 73mEWzvH60MJUPyWtoxSxl+RtPn8e18lKlyVU3h5ODk79RY0oTqUsLbYKfShyzEI4UTlX
	 E/lw2OBa28YhTYadDLCviQw+d266F0LBDA7bsoPefq8F8NDJfFzwqepaBKlg2mzMylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=h0ZNlfM7/ywZU4lr09DOPc8uVZqkag60Q3qgH1VcqQE=;
	b=0gHB7XHgyGR98sOdqFliioHRqckKq0mSatq8OqLT1zFFtK/+CzqEl9PQqzOE6RppXh+L
	 RYD3H/+f4YejOBtSFkQAGtF2urDHSTrLF1g5qyIcX9T0FgW5FimjDr8qYYTL3XBEoS/PX
	 C9SmFAX6khmsQOlkH7PpyQDb9brBvBJMu3VZwuXrOw1c3w5FZHav0zmWcZMUnmm/Ffg9Q
	 V9iWbjS8f1iCBgHWTRbA/Eu2qFPePJDoTD2Oe/b1GGp5s0CtobuIwqcFuSykH/xKt1GnE
	 C7SFySmwmxWF83Llr+R942z9koyaYcY7hYjW/FG0rRqg+m9taCz1MvDOCBq3HNw2KkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=UoTQoLv7;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE83606A337
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE83606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=UoTQoLv7
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be4fea434bso902e87.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428308; x=1798033108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0ZNlfM7/ywZU4lr09DOPc8uVZqkag60Q3qgH1VcqQE=;
        b=UoTQoLv7NsMGO4Q3RGBGTf/At5gKL7b8cZiddkZ0lMCCr7jB6GvC0J75OqKI6rSHbh
         zzLNSNMGxcWCJD5s7AbVXrDScZuMZaKK8bP0KqSXJ2ZyqqNjvQIRcIKwQbV8a+i4tFvZ
         7ddZaasehF5mnY+jKKPmMAC/c/egBo/ncyn7o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428308; x=1798033108;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0ZNlfM7/ywZU4lr09DOPc8uVZqkag60Q3qgH1VcqQE=;
        b=o6bZCIqWI1BmStVjN7c9p7p28+nKktQAH3jfD50QxX5M/72axmFgzlHB9/tcJoRHVG
         mv1qpYJxllJMq8HC87qenhYZcYXOUDri2hH4sAwM3v4MM9swJKD+MUo0lV7OjKnIooqV
         dc3PVQoXn5VCDjy/Ekzet2ZwlOIgHiiH0IgdPscS7DIbTRW0uXnTfgJ9FOOhCAoJyi1m
         gC0mrk8YqfyqSIRLq7lH42SrbT9JtBtNQAO3NviPB3I/VEMQxcWPb7JSlDxL061wE5hv
         h74kNlc2uGAoMCmGuHLaoRZZQzRcIgQ23WBDYNb3RUVD+XPzCIwQewJYeTjJ66v67jS0
         9EFA==
X-Gm-Message-State: AB4q+uFTEbdD7PtRCNlBm6Nc+vT4kINa3F6UqBcuF5TcM1NoKWq4eKsy
	+Az8w5PwA7ZiWNMULS51+bqfYOf+5wcKuQya5n+t/HE4f4eURazBdhg3kgnlVTLrokCjGMEWmlm
	yY40FiVi0Zw==
X-Gm-Gg: AZFdTZf0ddh7Qfi6uchIKAsSndRR1Dz78cbXPpUYbq4LARP36eu4/iBIZ+ObF5INs4J
	UpAN0qCtSPwg9ntMFxEUQ5SXYE2O3tOxSQFN4ixOFmbxn2Bw07KydYG01jY5YUUI/SaT+yWUhQB
	PsqjCOSwDHI1ylKxCrZnxJ2/XOdlHw4ItETiRddqnnV9+m1/NyYxGENogChjtTt3FKaHL7+D9EJ
	s5GsHz06KOpclxuDqfPLb2f7DZPZLmipI+E02XSxRcziFC8aVqMysyeimtW5hP4XSWnbiFT4hAr
	tMtDCtSZgQf+2tSJN1mhPnuGTQd3bjwTmC3xpI9XdCwWjwj4NkLogGU5QdLkVcUxjKPY/UAHzZl
	xD78nyCY8wVujzv1AKVJeGzeTXmd5Cd6AsbvZ0HUy8RS+oYaydraUrfC98vYb4toYQYPVLtqXIZ
	srQpYzQRG7xvJw8x+8ew0x3X4ZXtfXrgKDBBACOP3p6Qdwf435yffOwT+cqJSQUr8TAkLCGANIl
	G3Dw76kbU4ejtnL9k1HieMbHsGnJ8/XZB+jc7R3rrGm0fXjmFJky4bou5ighP7eTmzx8stQqbkx
	QGFK5kPCwJfIQDThHZhiL67PWY0JCdT2gHjqlblE9eFChbqyutk7lE9ZVGEdJKsW7Sh3vPBU0FG
	Npb6FayJ8DCgkf3ejWmt1NjekK1QNKBlpUdgjdHXF1QGk7NfGOxOxG09w
X-Received: by 2002:a05:6512:ad2:b0:5c1:4d61:2106 with SMTP id 2adb3069b0e04-5c55551dc93mr9497e87.20.1797428307960;
        Wed, 16 Dec 2026 05:38:27 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5402723f6sm1219368e87.3.2026.12.16.05.38.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:27 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 0/5] avrcp: Cover Art in the target role
Date: Wed, 16 Dec 2026 14:38:21 +0100
Message-ID: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BlueZ implements AVRCP 1.6 Cover Art as a controller (obexd's BIP
client) but not as a target, so a car or a headset connected to a
Linux device has no cover for what it plays. This series adds the
target side:

- a local player registered with org.bluez.Media1.RegisterPlayer names
  its cover with mpris:artUrl (a file:// URI to a JPEG);
- bluetoothd runs a BIP responder (OBEX over L2CAP, ERTM, dynamic PSM)
  accepting the Cover Art target, serving GetImageProperties, GetImage
  and GetLinkedThumbnail;
- the target record gets the Cover Art feature bit and the responder's
  PSM in its Additional Protocol Descriptor List, and the image handle
  (attribute 0x08) is returned while the controller is connected to the
  responder.

The responder lives in bluetoothd rather than obexd: it has to follow
the target's players and connections, which obexd does not know about,
and gobex is built into bluetoothd for it. Image variants are not
generated; the native image is also served as the thumbnail, so a
player should give a 200x200 JPEG. A new main.conf option (CoverArt,
default true) turns the feature off.

Tested with a Tesla, which shows the cover next to title and artist,
on a phone running bluetoothd with this series.

Asbjørn Enge (5):
  media: Parse mpris:artUrl of local players
  main.conf: Add CoverArt option to AVRCP section
  avrcp: Add Cover Art responder
  avrcp: Add Cover Art support to the target
  doc/org.bluez.Media: Document mpris:artUrl of players

 Makefile.plugins                 |   5 +-
 doc/org.bluez.Media.rst          |   6 +
 profiles/audio/avrcp-cover-art.c | 675 +++++++++++++++++++++++++++++++
 profiles/audio/avrcp-cover-art.h |  19 +
 profiles/audio/avrcp-player.c    |   8 +
 profiles/audio/avrcp.c           | 132 ++++--
 profiles/audio/avrcp.h           |   1 +
 profiles/audio/media.c           |  56 +++
 profiles/audio/media.h           |   1 +
 src/btd.h                        |   1 +
 src/main.c                       |   5 +
 src/main.conf                    |   5 +
 12 files changed, 888 insertions(+), 26 deletions(-)
 create mode 100644 profiles/audio/avrcp-cover-art.c
 create mode 100644 profiles/audio/avrcp-cover-art.h

-- 
2.53.0

