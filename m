Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154774;
	b=2Ki59dNgK2NVQMZmbiXhH/KYmS3bRy+P9pYXWNVtdRdutjSQ3jfk2Brs63dl9jdci7ub
	 EWqof216/hBpn40rdjpHMiIUxCVoHsbWGc04tSoJyZHcpz0PLek7OibbuzXetfIxUvW6G
	 8j/47tXdZugzHRlA+4y9cF3IJMbkdRolS9/YSmBTP0cJPT4p/t0Q8CA7E80JYqDoJN1lo
	 3gqqthpqTydr+eLXbrbSqOBdop1C99wumH4Cf1FuaVNzUkTRxhxQsFup2uac5PSvYk+DJ
	 EVKGtHlV8pa2AJhOaRBsnNON81JAPkC9IsHecN9xSqq6l5d0914UUoIHkDhEZV9pqqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TjE6UcbxcxdK+KbBPMclZosR5pEpghpaLOzSLIcJTfg=;
	b=K6qfxIxojZ7wknNdH8zYvJqvK36GeyeFrnnC7PqVGHRbTcCHNFgIvmdund8+dSc9YSOi
	 eJE8pnOtFzJH/k8Nykjn5tgpNi5g5FwRJNW6xrWxyRM+cXh+u4rWW+OzKF+AHt+bCy7tW
	 w0Zmi+T9OCJlEFt+S0hcEgW6lc6xTJnS+tdVKEK479ngqceCTmqqdedEyoWOjopE4BO06
	 diS0WKCd4B7iH5uNmGUAR08SxltiVui1AX1wQMr72+7gWB/6SpCeYiaMDUgjFuPiOPkP4
	 625pLrcAxYY6bF0Ohs+o0u78VxbATE7/4yerO/M5rfSoJ/VHZXaY2ZgNMjScQUMys2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=aXbo6F8E;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94AC606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=aXbo6F8E
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6942645f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154772; x=1796759572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjE6UcbxcxdK+KbBPMclZosR5pEpghpaLOzSLIcJTfg=;
        b=aXbo6F8E618sa574GiFjbzX9CAXmuRgEhUG2QchNSAyEhrZCgJ6ijqFrsphwmZFI3L
         Sun8LUQxTpO8dJSevZGtRDdSj43x0HQE1IC4mkrMMcDtHNhzGZFr51oD1frEnb3NUP5A
         yu6yU1CxJ6hQrGOmeM+ILIfrMoGIymC93niEk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154772; x=1796759572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjE6UcbxcxdK+KbBPMclZosR5pEpghpaLOzSLIcJTfg=;
        b=pjAmcMflTGn+SRRkQScvz68LMK3d9S1X5ouRZ/rlPEFT1R+JYfVBYL4KjuTP2el+oF
         gNbNOXdy13rK9wvTBT3Jdrcq/X+rDrGSR8fRyIiYpdnLGpVf4+exwb2ShmE1ZpRgu9bk
         SEBtHgLvRJf5JvXtzDqNY3oy6VE+1wkfWOu0w1/4bmBmJsQDxpuIGF2GP7jnmrHcVFFm
         zwYfUba6Ugw+YN91DKnysRSxVsbZXK2y40RYPRxuKY71KBgmMfvuG3PiJL5WVj+yh6x2
         eAmXRnpb/C0d3BsLQigiXjQ+VU5s02WgeD6OmTGeIuuNulgbjNrprpXZigJvfXHbhJjX
         7QPg==
X-Gm-Message-State: APuU4Z++YDwXSyxETepYEaZn2WXGkdvDZPRwkeBYUXk6ERPNiQdYjeqY
	d/b16E1oqhZTn6iz7JpbW+7iyVwFOoyhi91LdiLr1XhwM1Sbm6KAQJooLGMdaQlWUcM39e6G+VA
	DkBpE
X-Gm-Gg: AZFdTZfkdGnqW9u6uxE0CIOQBzakf0JMZuVN7U79/hTCKI21JSCcVAPB82e0SMVhQB3
	X2TMxnHZapE5r4c9pEtcCISi2YE1wukOnpGEEwfVIhWWzg8KKLagw4XPa45sBsOCEO8EB1rf1hL
	sq6EPfjVo4YEPWWZiqe3nf//zOyO81Z6rfl6SD2mXSZh5FC2ghJFvXoWM73KjKXPxaV2RpnioUs
	c67/iGiJsJEtvm+DUGb4ZbvBoigpIswH1rm+laDx5V34XbB+2qdU4aOUhzxVDWaOnCYk8zj8XSI
	SPAFLIKrKNlvkQIq+gMW3Yfgv6JPDPw5CfSZdJHjF5iN46tcXuz3RuYuA4kreP+T3NzCvtRvHun
	jkgimL9DBf/9wxgFgeFpMXUsbqDyX61fQ0aj48vGucgNDRhg8Zj7mA9XwRjwWqyXGRdLemfw3km
	O6B9RuQoGoTVzPqK43ISyesT3kv7vrEhznR0/48/HUzDnrYWEcBWAwTHbaK9paPBsU366Sd8jyu
	YkEtGzQMGODs5nnsxGpk3qX5I3O6I+vsrxm47Dd2pRjhSoSIbOfuJVrmHf+EInPJFTTlb4X384+
	6MWTWkTEIxjzRTQ6D86VC09g6ylmwNwubFJ1fhCgwA7I9tIB0Paw1vDUqXBA1f29m1w=
X-Received: by 2002:a05:6000:2883:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4abab02c469mr72116434f8f.2.1796154772140;
        Tue, 01 Dec 2026 11:52:52 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm61239692f8f.15.2026.12.01.11.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:52:51 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 0/3] l2test: Several ECFC channels and sends on demand
Date: Tue,  1 Dec 2026 20:52:03 +0100
Message-ID: <20261201195206.3563930-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

These let l2test drive the PTS L2CAP/ECFC cases that need several
channels in one request, or data sent after the tester reconfigured the
channel, which a single l2test channel with a fixed frame size cannot.

Changes in v2:
- l2test -k: the group's other channels are kept and closed with it
  (reconnect mode, a failed connect, the listener once the child has the
  group); each accepted group runs the mode on its last channel; -k
  takes 1 to 5
- l2test without -b: the send buffer grows with BT_SNDMTU instead of
  capping frames at the size at connection time

Simon Mikuda (3):
  l2test: Size frames to the channel's current MTU
  l2test: Add -j to send a burst for each line on stdin
  l2test: Add -k to open several enhanced credit based channels

 tools/l2test.c | 141 ++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 135 insertions(+), 6 deletions(-)


base-commit: eecfd959cf5ae9a24ee007975439747779804be1
-- 
2.43.0

