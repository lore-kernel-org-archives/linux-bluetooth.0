Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358537;
	b=E3M1slle65IIc4hmRqc/+jXE5szME4hDWG0cU7MRFINcDAT94iLrPmmWPJ8AEPlsdaXY
	 eyVuN2G+Vk0qjWHsUX+i1EQM106MEWT9wZ+zMbmrjPKw6SHOgu5kf/omoO7jpSRphHIlo
	 IyqB/uU5N0/F3QJh97qMiSz2wNLar84twynssRJjqK+BppBUFz7wXzZIghXIG+J+kI/o3
	 lIKK+ByOcPl3e9JRh1ZQ7jlSIWekwCI3K/9BIi0V2ferXz63QsD4GBW7avrTgI597+z2v
	 vaoO7FOHRmZreX3hr4OZd3RG/sETlZl3TRgYByXLhjJXkPZnI1b/7SrEY0aw6EKUA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TOH2W3VIAVFHgOPQpX4jgbabD9wEMMpM95RzvZHPHmI=;
	b=KQ1KZofZywRaCfnKrAvRWUMJgryl/B+mHBWHEAZj7fRZyEuXA+sRUcchzG0zfUL4G9Js
	 zRCMjvFiFNzJR3yJVdSstak7cSzQUgQQkIK8L8EG8URA4Rpwb2DGjSLmwJdf8fFZHuNIo
	 05u77Bih+FxLmlS+jtVaF7zHet+bL0LWthuHpaFBzQdvCUOxTdFmU4fTBrbCXDrdz/sbO
	 463v8Pxm+ElBa54slZvhOWtf+mPerR3ggQcCtAIyTFBerjm4SMrWuo+YAGQzwJfujC/O8
	 nFRWWYgpF9Gs55iBhF1swHDKx90yBIhkE/BMkTVLAX1IFNzA2LzahcleYurwmc59i0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBcxi2m;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE8F606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBcxi2m
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so496151241.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358536; x=1797963336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TOH2W3VIAVFHgOPQpX4jgbabD9wEMMpM95RzvZHPHmI=;
        b=cXBcxi2msDbIi6dtjmvYzXCuPMZRCFXnnIlksiyTBCYBybGyYtNsLqV5DIanLMpoKI
         BvLaJAiOXm3/iuPXMWPdXqxUEd0wl2Gt9kglbjyrY0d5FU/4Q9RATcYwZY0LPIeA3R24
         X03DKsWwKbLhytd4qqmkza+yOPtrdxuquLcb3CydCKEReH5N/m5YMWw7+DEqDKTK0X5l
         BFHo4pqpeYOSQxfIgivVsBpZ+/TNmlnUhRa7U+/xvdi+3bzyYdHGHX247Eg+rpK4WSyB
         u8hqTjt9cEC8rHi3dQ48qYMErXWRyZXTd9rdwnEkx0dqCYhtAcihY2KFgGGcJyhEZGHd
         loIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358536; x=1797963336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TOH2W3VIAVFHgOPQpX4jgbabD9wEMMpM95RzvZHPHmI=;
        b=PPGqz+Q+Syh2TXTP+Nrmr8hy0+YDD6RjilbM8JxI1JWD2jMH5wRtu6Wv/LYpGOv3HQ
         1WrFUhsoxb7HQwjRugJHNSUPU8QKWDj+6Qxqk45P+xG0aGTWakRUprvCUYdR6ULN95xo
         dKNkoAxoEGCjjNFHiAl58HMJdvszCDQIsaVNmlfpmxSStLHoS4+Ko/8ukzRKO1MfsXT7
         ciixxnvqisOQYcRPWUS74QuyRuVJYXB4FxLEW1Gj6s+Hgb9xnpBuB2eu/AmPW69/ejsF
         7IjXxg7gahVlIeHNCsiftkIKYwf/N2Id0nVguQHOszfONGkaOriz9ZLFBqQdTrYKLcqr
         yjeg==
X-Gm-Message-State: AB4q+uHvQO7xAQneLs7HYGRQz1CZVOLLesyFWk5I5GHA2uSe6m9PLhLI
	Io9Qxo8eM2nXgAPwXFDQLMsX1oxL3//turzH5q/oNCv+ZWKiS+fiwbPIqVepFTMXQoU=
X-Gm-Gg: AZFdTZfh3cN9kR1JWOZTEomn7glue4bnrn/wLCmoVy5Dx1YhKFosEDZub+NKKnVgKH3
	vyukn7VVhfNm/knOXLho8bZ7sDNlI1ZKxIqkaN/IHA+svK5aXuULwBkATpK6ekOrcEVgOnvxCqS
	T3FepESTUpX60agSAPBLDF8Cw3skm5oWRmEEPuKNUhSH1O/8JVCtAB3BdczUjDiD2+ThCOS4orn
	ARWTA+6MWo4+0LM/51OQ1Og+P85cqfY0q09uV0BkghDNkpNwXtY7DegTd0mqBOOmtIgPAl658oE
	NJa8x72uduP93vUF2yK0O1xkaMwcD8z41yRbdlOQ2kXgCV6V+AwVI4wZebV11JwyDr/mbsjaDh9
	LA9BugGsY/3XTmCqUQRPEnHyydjc1KZoz3XRki2M6AgJAyz3VFiZxi1RanvYwdmK8ACC2OA30+L
	Qr4dbz7ePBj0TC9p5Hed+Exmhwy7UxBCkdA04+oBZaW8FsqfrqheXXtyilsnrCY11A0llBiB6+d
	k0bc38rzoGrmPp8yG5nfJ4XnT3GTHTKDTKZQWRr40J4YFNhLH1otAqjOBpTKh19GnKjNtKILHdZ
	CK3ObhrQ/NQlDqAHmzhDX0wpPZoCKYVU2h63xd6MXt16i9JlWcZn0Vq/59YsC9eCV0yeFUnR1nz
	QRlTafnJa5Bz4txNnlX/weEqo7n9R4kzRk5W0tcUdZzbckDgCaIkR7hU=
X-Received: by 2002:a05:6122:8185:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1ab6d80f7mr355938e0c.23.1797358535572;
        Tue, 15 Dec 2026 10:15:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 00/13] test: functional: Extend discovery, HoG and LE Audio coverage
Date: Tue, 15 Dec 2026 13:15:12 -0500
Message-ID: <20261215181525.1730655-1-luiz.dentz@gmail.com>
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

This adds 17 functional test cases, including parameter variants.

Observe a timed BR/EDR scan from a second bluetoothctl client and check
that discovery ends when the scanning client exits. Exercise HoG mouse
reports during inquiry, during SBC playback and after a daemon restart.

Check LC3 presets in both directions of a voice call and with SMONO.
Exercise coordinated sets during BR/EDR discovery and adapter power
cycles, checking the channel assignments, negotiated QoS and transport
states. Also check that both members can disconnect independently.

The manual steps use bluetoothctl and the scripts in client/scripts.
The four-host cases use a dual-mode initiator, two LE Audio set members
and a BR/EDR-only peer.

Luiz Augusto von Dentz (13):
  doc/functional-gap: Document timed discovery
  doc/functional-hog: Document mouse reports during inquiry
  doc/functional-a2dp: Document HoG mouse variants
  doc/functional-bap: Document voice presets and set tests
  test: functional: add timed BR/EDR discovery test
  test: functional: add HoG mouse test during BR/EDR inquiry
  test: functional: add mouse variants to A2DP and HoG tests
  test: functional: add duplex and SMONO voice preset checks
  test: functional: add disconnection of both BAP set members
  test: functional: add 32 kHz duplex voice with HoG input
  test: functional: add power cycling with BAP sets
  test: functional: add BR/EDR inquiry with a BAP set
  doc/test-functional: List the new functional test cases

 client/scripts/bap-duplex-lc3.bt |   4 +
 client/scripts/bap-source-lc3.bt |   5 +
 client/scripts/scan-observer.bt  |   4 +
 doc/functional-a2dp.rst          |  18 +-
 doc/functional-bap.rst           | 135 +++++++++++++--
 doc/functional-gap.rst           |  18 ++
 doc/functional-hog.rst           |  19 +++
 doc/test-functional.rst          |  12 +-
 test/functional/test_a2dp.py     |  36 ++--
 test/functional/test_bap.py      | 272 ++++++++++++++++++++++++++++---
 test/functional/test_gap.py      |  24 +++
 test/functional/test_hog.py      |  32 ++++
 12 files changed, 522 insertions(+), 57 deletions(-)
 create mode 100644 client/scripts/scan-observer.bt


base-commit: 7ee714ce58a25b5c350294d80d34b7428ac50706
-- 
2.56.1

