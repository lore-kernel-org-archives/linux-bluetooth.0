Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849449;
	b=h+SZ8NIOfXtfFkPIURisUWMWZfISFNSCLtehFtn5olRoIBoYSwxCNLdXrCmBf5Y/oAws
	 LnyV8D7rwgzPIararipPHlOwXB57v74wdsPW2Yt0VNz73HIfmn+HNyIVikEqtEkne1jtl
	 xQ00CuQ5gNRU3HqULBGUpkjANxSekfpFiIioT9uhvqZMA8rheR2udhaa/nWmSaMYOlXWh
	 D3lVWvGUO01Ut7UzttCmno8FO6SR2oaYaUGZiBYcKdauRA1IZRRRZ4V/H1O29jEHH9Dop
	 f8tPtR3grZxdWqTwOA2EXeIuwZBie6zAy5Gn1EJGZJRXbQtqtSKRg2YCuTF/2ezUTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZtSZ3F0yBs3MI5tNNl2I9aHfvkyrDpZ3CgT4Gx4GwZ4=;
	b=CUBARRp9gRmZOaOCbr/Za6bey+X85Vvx4sioLBIrw5IXVxCt2hWk61WHR8ymecYwy8HC
	 +/PKvSJVQRcFkcoo+IAPYZGRBPbuAAAJsi+U65iDhQc9/+B0Yao3BDj9T/8+9fVkk3sNH
	 VPpu5VrXoi/uyGvBTCeeX9yNAblFyULhT/yHwaMfeBG3ppk8z8Q1H/C9VVxChoxlmAs0+
	 cG+tQN0XQmIR59E4WwALJJWEA8anK7h+kO62eb0+HytRx9ZiSZh2KG3TlphgEO+ZQF0Z+
	 Q9Zpv/IPTy2+9NGjiKYEStmcZvHB5NzOUE1Szbs45gMTF1JCNLa9qL5JUUjftkYaFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLYD763B;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFF8606A33E
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFF8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLYD763B
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso407534241.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849447; x=1797454247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZtSZ3F0yBs3MI5tNNl2I9aHfvkyrDpZ3CgT4Gx4GwZ4=;
        b=PLYD763Bd63stPHzioLnRnguPoNgMFaSt1PhuruxfdhLUoA8OWfPP8ld/v2Pzt1qgj
         lBkfCPRTpBmiFqgZYy3QdUELDuZ/twRC05nwaJoFUkAAnnxgjlB9WpcnC5LzZmshQR/n
         mj4L46yaJUm7dviAni1zuSM6D0mtNEmugujd15o7l5sbZ8V+y2wF16ZT0S5Fi9SXz0gX
         MX+Ws3U5P//3ExwBJuSnSYpGALlcNhGV7OZbAmIQGrHoGalZF2r29LYePKSYRbZv6rSf
         n50bLOERMXXfdYWSutjZyT1AI0vbrkaHqrtz6xrGwimmU36fpC5YrpuhVdNqmCdXPFIG
         w2DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849447; x=1797454247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZtSZ3F0yBs3MI5tNNl2I9aHfvkyrDpZ3CgT4Gx4GwZ4=;
        b=EpCZeutV/rN9DRV7/gdqsovEjLcgGhVOv5R1AFx/Gw9OGO8rOFKMCcZ+cRzX3q7GzK
         1DRRWDggnNhC1cug+8WCNn3JjzCJ1b63HN7BZNacCy581kwDlOub0JXl1z60L/lXKwsM
         6RmoWITbqOUrat/4bOCJWW+1s4qsK+a4PHMVsiIEwGX02rHitxKy/yov1Wf8LVoxwsFF
         HK+iZaUUvanY0wHVc9YR5gRMdeY+oTD/JZRlU5y5nMVsObh+/8ZxO40r/Hu0og9ArlKb
         ENNBve1kt8FkVmuPiRfBmWnHCI1qlr8YkoCfkpS0AWmN2fLBXN/gnFj8kIFUuWUjnAp1
         Q86w==
X-Gm-Message-State: AB4q+uFnRoHWYqDwI6s+b6CIOsf6KoPR/ltLMJIqk1sfwqEWIFtiboTZ
	POgy1FP+EYAmw5K0CqBstZ64Y9retMWF0ygfbEGiIyHH8xNpfNDwWJEI9qqswA==
X-Gm-Gg: AZFdTZerVNVejf7DZg+0eNIZwVj6YnF5TEP4t4LHOfxJ5B50z26Er77mNY72RS3HmPv
	FaWptMU/yehvudoDUPGl9HaeanasRgzpNzULo9KSyBLmp+/kbnbLvQJc5CmvaqMrbOZDIWZGsIl
	s4cCRK4yhG8ZcgpvwRLxPmIMpgDcZbksZCSSM2qAarEDlF+VVR43Bu4I5W0zcY9loSxR7GRw1e8
	+VCuvbbIXEs9wE0eTIGZL9u0of1dknr6CQ3cWOLzKMivr6KjOFygSnmZ/EJLVkyWDwuuSXxFPYg
	GwzujRqEL6hMMB0vYxXUKRjlMM+Vv5PzpoEASmKj90w9v8IzuxLxwk38vICXgwVciLvyxnhQCkj
	jDaYPprrwFG/O6h71hhzpMwbktIx9w1kYLKe9WKKU6uSLojLxx11flf58zwNvxerITXjEUAbO2l
	/NDjNnpdY8T+G0QjhBivAyEzQSvCjizIzJUudR1SrTkx/fP3OmNunKNlZ3jrOZSEwGU8pOnksMO
	F5aeZ1gSrNZAXZ543K9UjKYBtg4LDYr+WujJoYFcaDK7GpkInzCJAx5Pa1w0MQpfz64ksQ2FNnO
	Y8oeD5clllngwMxwpzw8MSb1OcbnF2kTPllujJJW135b/Wa2Ju0JHRjPLj2XotstefgMt7PNx1R
	WjaR6ccrY1BQr0uf3OC0hcyWQ1/J7hcwUTBN1scCB8c5Jd4AgaQ81Y1k=
X-Received: by 2002:a05:6102:50ab:b0:7db:1519:6c31 with SMTP id ada2fe7eead31-7db48f46345mr1587927137.21.1796849447117;
        Wed, 09 Dec 2026 12:50:47 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.46
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:46 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 00/17] test: functional: Add GAP, OPP, HoG and LE Audio tests
Date: Wed,  9 Dec 2026 15:50:20 -0500
Message-ID: <20261209205037.3312681-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

This adds functional test cases for GAP procedures over BR/EDR, Object
Push, HoG mice and discovery, BAP discovery and disconnection, SMONO
(audio configurations 8(i) and 8(ii)), broadcast audio configurations
13 and 14 with the 48_4_2 preset and a unicast stream alongside a HoG
device, and lists all the test cases in doc/test-functional.rst.

The tests are driven through bluetoothctl, obexctl and rctest only, so
each step is a command that can be reproduced manually, using the
scripts added to client/scripts. They are documented first in
doc/functional-*.rst.

The tests uncovered:

 - an emulator bug reporting devices with only Page Scan enabled in
   inquiry results, fixed in patch 6;
 - an obexd crash when the RFCOMM socket cannot take more data during
   an OPP transfer, fixed in patch 8;
 - a broadcast sink reporting a transmit MTU, as the QoS used to
   synchronize to a BIG was set as transmit QoS, fixed in patch 12.

Dependencies, kernel:

 - "Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry
   Scan": without it test_gap_discoverable_timeout is reported as
   expected to fail.
 - "Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's"
   and "Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo":
   without them test_bap_broadcast_ac13_transport_acquire fails, as a
   broadcast sink reports the QoS it was set up with rather than the
   one of the broadcast, and a receive MTU of 0.

Luiz Augusto von Dentz (17):
  doc/functional-gap: Document GAP test cases
  doc/functional-testing: Reference functional-gap
  doc/functional-obex: Document Object Push test cases
  doc/functional-hog: Document mouse and discovery test cases
  doc/functional-bap: Document discovery and disconnection test cases
  emulator: Report only devices with Inquiry Scan enabled
  test: functional: add GAP tests
  gobex: Fix crash when the transport cannot take more data
  test: functional: add Object Push tests
  test: functional: add HoG mouse and discovery tests
  test: functional: add BAP discovery and disconnection tests
  shared/bap: Fix QoS direction when synchronizing to a BIG
  doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases
  test: functional: add SMONO and broadcast AC 13/14 tests
  doc/functional-bap: Document unicast with HID test case
  test: functional: add unicast with HID test
  doc/test-functional: List the test cases

 Makefile.am                                |   1 +
 client/scripts/bap-smono-8i.bt             |  41 ++
 client/scripts/bap-smono-8ii-left.bt       |  42 ++
 client/scripts/bap-smono-8ii-right.bt      |  26 ++
 client/scripts/bap-smono-initiator.bt      |  43 ++
 client/scripts/broadcast-source-ac13.bt    |  40 ++
 client/scripts/broadcast-source-ac14.bt    |  31 ++
 client/scripts/gap-discoverable-timeout.bt |   7 +
 client/scripts/gap-discoverable.bt         |   7 +
 client/scripts/gap-identity.bt             |   7 +
 client/scripts/hog-mouse.bt                |  39 ++
 doc/functional-bap.rst                     | 315 ++++++++++++-
 doc/functional-gap.rst                     | 257 +++++++++++
 doc/functional-hog.rst                     |  67 +++
 doc/functional-obex.rst                    |  68 +++
 doc/functional-testing.rst                 |   1 +
 doc/test-functional.rst                    | 217 +++++++++
 emulator/btdev.c                           |   2 +-
 gobex/gobex.c                              |  16 +-
 src/shared/bap.c                           |   3 +-
 test/functional/test_bap.py                | 494 +++++++++++++++++++--
 test/functional/test_gap.py                | 356 +++++++++++++++
 test/functional/test_hog.py                |  71 +++
 test/functional/test_obex.py               | 128 ++++++
 24 files changed, 2222 insertions(+), 57 deletions(-)
 create mode 100644 client/scripts/bap-smono-8i.bt
 create mode 100644 client/scripts/bap-smono-8ii-left.bt
 create mode 100644 client/scripts/bap-smono-8ii-right.bt
 create mode 100644 client/scripts/bap-smono-initiator.bt
 create mode 100644 client/scripts/broadcast-source-ac13.bt
 create mode 100644 client/scripts/broadcast-source-ac14.bt
 create mode 100644 client/scripts/gap-discoverable-timeout.bt
 create mode 100644 client/scripts/gap-discoverable.bt
 create mode 100644 client/scripts/gap-identity.bt
 create mode 100644 client/scripts/hog-mouse.bt
 create mode 100644 doc/functional-gap.rst
 create mode 100644 test/functional/test_gap.py

-- 
2.56.1

