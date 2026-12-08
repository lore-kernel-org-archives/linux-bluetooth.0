Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747187;
	b=AyabzMOT3juHxPjiMtwrLeCgJuF0O2hgIASFNAAtaBkU8/l2rBne9GLbhjzWiFXityDX
	 TS/8xPzkC0ISi0ftGwpChEOoGa164QjRPEatOxpFhNn8wJvAfsc0E6Id0nk5ARa888XIa
	 eH6G0aOU6SF4gbQz7Vw2aVOkgN8RAed08uTMsD52BkNBWvmBA7AVBGS0NxgqWfyP8hUOv
	 ZXlh6aAkVqi7PqrYCY8uZdvi2mC+nqDqA3o6ATuqAJJto5tizEDHeQQbiIk/7Xla1LO/S
	 4xTlUd3ujZEvCtbr4P3mRPMSQTcI2mAr66onJTuuC5Q1MtpDReIAp1dRzkHZffEl0hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zSlPWok62x1OTS58qqndgyWF54zAqxBjFc071yW0pV0=;
	b=ltFPX6aBazVYEh14Gm5XXi5gLx78L3+1hYJli/9HEBAzJLwVxrw3TRZDaWbfYY2RQrxZ
	 Npcs6OuGQd9meHzYAj09RU6Lwvl5OEP9yINRU2EhYPSQ/Lq9NJ/bW+uLG2Bts43HjeLS/
	 Ru6p3a5qliNhgdeeJ21swR9TH5gkBHLJmoYKzdKYuuu8tMBEs8KZui+0HblYDiSiGXr4J
	 kmJPftfV6bI+q/A4S89YkMBcCYzo5oGeUsU+KbJaA/0+B4DcgafNgU2Etxl5ULEIOVy1H
	 xGUHBTvHbWeN2/xzrwSGMuiGgZXiregfDCeyr9yhVt3KPBN83BwfSEtIQ1cBEk1Aw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HROua/9n";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6EB606A684
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HROua/9n
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so153435eec.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747184; x=1797351984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSlPWok62x1OTS58qqndgyWF54zAqxBjFc071yW0pV0=;
        b=HROua/9nvBZOFP9f/nE4MZX+aCzwxcu3cqyJbX4SMhbxdTAbBwlw46dN0urT/2Fnln
         vgKk1HiYicQD236+ysTQHzdiJS2ROVM1ACSH8QRZ/w6BHt+j29LwYjEJiVm33/oN8p9C
         S4MmkSPZi5N3gG/o5y1r8MUh8zezJcN3MnX1H2UMcGV8ZjxZi9ks7Empo4RfsdTzkiHP
         euAAoUrXPyQiS0IvPNQsYlFESIcbjmrUxpgkdqf1Evm3Zj+kU+4uQl88jt6fjSNuUQce
         R5hyOc4KFQswa17KPNpKocu4P85jjaoqFFFL0f9qb2zPCk6A1Sw/aDbKg5hSowllyxzQ
         PnGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747184; x=1797351984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zSlPWok62x1OTS58qqndgyWF54zAqxBjFc071yW0pV0=;
        b=kybNSLmE0M7D5ioIW+WcZwTmCTuTylBKUB4q1jrfdx3ZGqB9aqkNOAYl3xFUjmV/eC
         wCFSLH6t1Ws0hE8xSkQwPhAJz0sv4PmQJ/6rFM7r2cYpk8rPL9Tc6R8B235kVMEK3Nqd
         tGYwnk5g/ta/ApSB1H7Bdv6a+RCvGtdjfnmJebewmjwGLDoTPh9LCihN7/e0SvjQ0t66
         2glS8Y0Ispw4AEaPtnhzrX99JG4wOrF6K9qlhNLHWAn2Z5sSWAk6368xeQslcI/vg7sx
         kZeFgl3ElcdV2hFfL+zJfQG9cVwOwCFU2M4wHcrsBsBmwbSE44swmVA5m8OCjNthHP/t
         YVbA==
X-Gm-Message-State: AB4q+uE2qQpgrntJaPDXwSCJIEgKZzqQFqkGlbqRSlRviA5GeXV4oPTc
	XhV9pUR0m8HUsDQiAb868guA8a2safPz+zPhB1kisnGxfjLciF5m2oHINeiwDCox
X-Gm-Gg: AZFdTZdsbeebvN5A0q+VQm35wZ6k9PNWZR/oWl9JBkV1+HBk4R6qg+EuYC8Sc/HhwI9
	2qxoH9PnDDH6kbCAIyCci7j28gViF9HWoyVcq5+FxDXK94ESNaX9WHti9/V1gr9zYrHTMMNcJi1
	tz6A+DH0zttNkNBmzAuy8qfBnd+M9liaMqLzmOjJqa687E7IOs+ES7lLYFTNqIkFz3I7qpjpQl6
	bfm1JnRQ7ZW4DiEyWPBGxNUeyQyDi3AUm+TPyzI1B4B4BCdE4daw+vmCcWQY9Jb+vhwqtyH/Kzt
	wRlx3xYIpQ/VBX82m4YS2pXo1qy+5kCncxfKg1TUnpUnsipolqFQT/KogW5UGXQbgMPHQAjhz2Y
	9cIRlP8oR6s19rO2sD8hBcuCGaioZMY37ILurwvprSMj2hD8sSB4qRbL+AinK7wPqtq+Gs+WhEf
	0mGHzU06P9MUEqEDQ4AzHAhVgUMakjmwZ9ifqLTA1Ak5LRwZnu8NQzTOBejBwaI7oyibzRE1fKQ
	npp7jpB6cVAbBKV22sWAdSjJTFtSuzNu+QvWum2MF++Hu4HtCDFpk5KQivVQ0J4+jFDsVhMhDgY
	CBguxJZuWGywkhfozozesCu8dqQ5ykjelkjFUos6dVeTjTraK+oaliRj1SL9KGepmwiOUC5udPo
	1s4FPYxiNYWmbyTTrkilL
X-Received: by 2002:a05:7301:1c15:b0:382:8358:9e03 with SMTP id 5a478bee46e88-389bc344b58mr62509eec.17.1796747183590;
        Tue, 08 Dec 2026 08:26:23 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm60782010eec.2.2026.12.08.08.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:26:22 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH BlueZ v2 0/2] device: Set Address Resolution on bonded devices
Date: Tue,  8 Dec 2026 16:26:01 +0000
Message-ID: <20261208162603.1275131-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204164201.865006-1-weihong.guan@gmail.com>
References: <20261204164201.865006-1-weihong.guan@gmail.com>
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

v2: Copilot's review of v1 (bluez/bluez#2983) found that when two Set
Device Flags requests are in flight, bluetoothd loses track of the flags:
each completion records the device's pending flags, which the later
request has already replaced, so the first records the second's flags and
the second records none. The fault was there before v1 (PAST, WakeAllowed,
Add Device's Device Privacy), but v1 sends one more request, at start-up
and on a new IRK, which makes it easier to hit.

Patch 1 fixes it where the requests are sent: each request keeps the flags
it sent and records those on completion. Patch 2 is v1, unchanged.

Tested on a Raspberry Pi 5 (Linux 7.4-rc2), an nRF52840 adapter (Zephyr
HCI USB), and a CH583 peripheral with privacy, paired, then reconnected
by the bond at a new RPA and again after it reboots:

- a scratch build sending a second request (Remote Wakeup) right behind
  v1's: without patch 1 the device's flags go 0x0 -> 0x5, then 0x5 -> 0x0,
  although both requests succeeded; with it 0x0 -> 0x4, then 0x4 -> 0x5.
- both patches as sent: 3 of 3 runs, no Set Device Flags failures.


Weihong Guan (2):
  adapter: Record the flags a Set Device Flags request sent
  device: Set Address Resolution on bonded devices

 src/adapter.c | 74 +++++++++++++++++++++++++++++++++++++++++----------
 src/device.c  | 57 ++++++++++++++++++++++-----------------
 src/device.h  |  1 +
 3 files changed, 94 insertions(+), 38 deletions(-)

-- 
2.47.3

