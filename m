Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528843;
	b=bUKxxSPY2+F6AFywvh1HFr2E9DWMbYilRBsgib7VJJB7CIy4LtZfXiEMKzGWUZyUEIn4
	 qmZ6MlqyG/i7eAbUJrQBFxoas4yqJLyw7E764L50ppg26vD7qCdPICNpqO3OHmHRp4Ayr
	 PubNFojJnb/ADZgMfWtMRUaIULToR0dUVa2wLtZrc7zCYi39L0DOLofO8lF436zWGekkM
	 FxfFF2J/m+Q/ZA5Z2b/R7PZ25S6AjgHhoPCyYsCsm/9Gi2cF78usBzEZd4rCOT1pRK39T
	 pvrRrkxOqS37pM7nqa6mmt3DfYyj1Z+hmWOfrGUTvMGL80QX9dfnlmvtdgFbVCfPF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W1tnAZV9+YUjajNdE14gDxk1m3AtvipVJ0bk7/P/fvY=;
	b=jsW2HkKS5KYfs1mX3lSBwcezjDDgeZJNpAcTCO/pGWgjGSPSq7C9bF0o9OIOlmnXZAcE
	 6gRIeMvZ4MloGNva0ctvsCQkOLDeg0R/b3OF6e5dnKt56ohgMJYzxoy/JWHUJBFBLn8Gz
	 YCIY/GBcdlQ5G4ElSSHUmXePvuuMCDLgJHeCJ/fENBZnd5nwbJ+LHrkZG1f8FVc8L9PHg
	 AbJblnzcFifz8+sIIImr/ksaDcJdjK4rfRqAdBjg2pxDq7Os5skLQ3lq4eNbSuQJn7o1Z
	 G0kItnFmW7cfxysIAabnW3oHRxiqZbY6pKBqGv+zBSNQcmrMLaUJ0UGdynwvKt9dq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTLVoTXE;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659ED606A684
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659ED606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTLVoTXE
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f17c7bea8bso503297e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528836; x=1798133636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W1tnAZV9+YUjajNdE14gDxk1m3AtvipVJ0bk7/P/fvY=;
        b=vTLVoTXEg/s1Hz5zyNNWWJw6LgAyjvHpUigiobBmXhcFitBg0nQqV95qz+n9q+so6S
         Q498D0448CXvky3cEEbReEVO95wiNY0g22bNgoVsy8r70V0YBPaPRjJJMUe4dGmSmhm3
         XPwIBS8gJF6N8S5S9S8SKKjFxr7n6+hKKZzxoQDU9X80jqEvZAK2n97oSHVeSIatfPKj
         KBqAtCeGbOmEz3X0SdT95pypFjkfzQI2SxAvynJLud/AJPHUwOTVJIGIpPFqjrXVxB0B
         jN63c+JEl84dlLndjly9mL/lmn8NKOPPre/A+174fFBmoryp7UbrrsaztXtCQQE4k+0k
         3VSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528836; x=1798133636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W1tnAZV9+YUjajNdE14gDxk1m3AtvipVJ0bk7/P/fvY=;
        b=GfSoINqC5ItO8SqHHfWXf8W+6Y6r5/xyhyL5CHNiSJuG8K4gYxAg+aq16Rh4lm4fWk
         18U+o6muolPDE2c/RlWsKaWLgKG7YjWTQQTd9I7SmiAxktxhhY1IKZe8j25dssY6aA/S
         IIkhq3NgUlpmDlHZ/I1ZOmbwNkvDMD6SlVl2vMrbkQ3L2Q+D4GQMnzioeXlkDX+nbfhG
         LJBp3Ujm4zJ9c3fvmPn+qQkgMHg0jsNRDFJWi8PK1CfOc9MgyL7dCrSNEM4I9Glp4UKQ
         DwrY0yV/TSgdfUrK6j/Goq9TDPY5PdBdUxVy9PS3jvnjUVqtmHRMXYb0HCoUC65N3IMl
         BuKQ==
X-Gm-Message-State: AB4q+uEUsIx/JGFGXwAu4a/dJlTPrD8zTE4AGWlKWWv/VEltKuJjY2ex
	XuRd7VODh279DxxL5p8Vw5U/VczcEIrYsuAvF2NbAIdwSKfHDDs4rTCzheyN1eh9X7c=
X-Gm-Gg: AZFdTZcamUhJ8IPezZgkWEeKOw1vzWQY4qq5Wa9vFhMeqP/7vScYUhD//+3z9eVvPfd
	HlyhrF7Qr2GBD+wbuLv7tWBOeKkuixpO1oGbnZbJ8eWFty3o98HRTdQSyRB9XzBceYqEPZXWAUB
	Tg1EIPdtHisnT16mR03uLx1PCe+tZ75pogdC+ZV56av7/gY/1KEXr2j/6DdS3rHfSivZJOmH9om
	un2itnasBNxfrgnCHVZO/zuxCcFzn86sgZUAkbzIyigaHGJ/MCRbraxCXtqY0ONLulVVpX2ZRBA
	zYbgWTIm1YbB8dWBqIz6PFWGrwF8O3MM4/35XCmhjKYpTNnk1oUfjRH5c1Q09v+8pvsALhZnEUt
	EGZLEN9y8P7qqW+9O+Z+wtR2Sh4NwL3YQx7IwzqHbDmKe24wr7rS/GXpJShrcYXCbjQ16L8tTNt
	ui8TPaPj8btz6hBMU1B+6zyaKUv7E6us916Bz7uTthYwCvbHIKrSfh1m4S6FDYMDYt4aZ6FkLbF
	23ICexZZ1Ckt2UOLunZYwmduRFmL671rMRPGqMNkKfmZ/j5ZI5q6UNVWxImh3qSQlwS39LmcsSg
	5ZchznGO862FClhgwIP9Oc+kgr8EY2U1XjZoQHfZSl23zELV+qQIk13n0g+GpaHeoPOIZk2tfJZ
	99gcw4N/LNFaIp7Jx6eG6x28y3xpR7r6+aKrAhr4F/DvaAY/erR477ZpYU4bFpJWy7En3Uf/V9u
	n1
X-Received: by 2002:a05:6122:894:b0:5f0:4b06:4c5e with SMTP id 71dfb90a1353d-5f1bf8fd13cmr1605385e0c.0.1797528836313;
        Thu, 17 Dec 2026 09:33:56 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1c13f8aa5sm551557e0c.4.2026.12.17.09.33.55
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:33:56 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 0/6] Discoverability across suspend and resume
Date: Thu, 17 Dec 2026 12:33:41 -0500
Message-ID: <20261217173347.918467-1-luiz.dentz@gmail.com>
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

Document how suspend affects Set Discoverable and check timed and
unlimited discoverability with mgmt-tester. Verify controller state
after partial command failures and check that private advertising
resumes and continues to rotate its address after discovery stops.

The companion kernel patch is "[PATCH v5 1/1] Bluetooth: MGMT: Expire
timed discoverability on suspend". To run the tests under QEMU:

  tools/test-runner -k /path/to/bzImage -- tools/mgmt-tester -s discover

With kernel v4, 29 of 31 tests passed. Rejecting Write Class of Device
left Inquiry Scan enabled, and the two-set rotation test timed out.
All 31 passed with v5. The rotation test uses the minimum 30-second
RPA timeout via debugfs. All 43 make check tests passed.

---
Changes since v2:
 - Reject the class change after Inquiry Scan is enabled and verify
   that the controller has restored the old scan mode on failure.
 - Wait for the next global RPA after two advertising sets resume.
   Check the new address and restoration of the other set.

Changes since v1:
 - Add tests for failed scan changes, immediate address refresh and
   address updates deferred while active discovery pauses advertising.

Luiz Augusto von Dentz (6):
  doc/mgmt-protocol: Define discoverable timeout handling on suspend
  mgmt-tester: Check discoverability across suspend and resume
  mgmt-tester: Check Set Discoverable after a scan failure
  mgmt-tester: Check RPA updates on discoverable timeout
  mgmt-tester: Check rollback after a partial discoverability update
  mgmt-tester: Check global RPA rotation after advertising resumes

 doc/mgmt-protocol.rst |  11 +
 emulator/vhci.c       |   9 +
 emulator/vhci.h       |   1 +
 tools/mgmt-tester.c   | 614 +++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 631 insertions(+), 4 deletions(-)


base-commit: c0a730900122b0aa87b01e748870280f8d8ea35e
-- 
2.56.1

