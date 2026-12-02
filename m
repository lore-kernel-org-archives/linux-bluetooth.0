Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224670;
	b=gpk591WN6Bb/Dq5TIRxARnPWQXzlBDoUlzuAXWL3x9gUbxZYikQpcxJiQrDEDMzo1LLR
	 xvR0T1BMv2FukrLRpJi0AjMPyJvJbkX3+dx1vSDl2EfrhHKIGcOew9BsLdBwNUzkJEieH
	 SK3W/WrM0n5khj0zSIqo51dTTyjP+FkQUk+nEGsKM48PN4L77RC+BgFo/J1fWB3aI7DYW
	 MxziVifZTt0zfh8N4AMH0yMMrgMLXxXLM9dJnLSbKCzOTs7ZMTQEKEeS7MJtYz31eSLA1
	 rXpwjI1aG6prOJzDPb0qYrdXTkEAE3Nhp2i8hHL5QwuRWvdJuTmXpGsjyC3EPKrJjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ql1lI8vf0aYsVmszpwFgG1QM6zQU2GqGjZtW58GuRgE=;
	b=eHucP6wz08+7XNamZm/17MF9eCmBpVmSTmy+8xmlIO+Fgm1gF94hYOv1ur5+MsQFGMmm
	 evIBlevsOsvdvsoU07i5oFQiDdbjh81PxbAcsMg2SSPR8zqvdvNe39sMFze8p5HOy8i0X
	 mHsAJ4MjubCRDbXDxrZVv7tlkMZ2Knlaw1zTS+BjPGSimrTiwL4brzsSSCHHpNLcQyIxd
	 jIf0KhIpR5s3aP9Ug/Vm9kvFkaJidsPt9Wu7h1Vtts4d7M29P1fTcUiNq3weY63MWztno
	 ZvaCKcBUKkUA1qFT8lqEqmreydWHFNTECBavd+yJWZ3tRCmtkBsSxyIJUu0IgrzY7gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFoIY4YY;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C65606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 15:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C65606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFoIY4YY
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5890269f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 07:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224669; x=1796829469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ql1lI8vf0aYsVmszpwFgG1QM6zQU2GqGjZtW58GuRgE=;
        b=QFoIY4YYvPYX3AxqChHwQehplOhdFbXCETfZJxwWr03NvQjkqOTpVcsOPP/VzK5BOQ
         vaGi83iK+QF/3f4wmku42iSWPGSiIL/lMNXg57wJswB8rOlOnDQM+DdgYdWAIykQsiVz
         rYsujCPVJOuMqIxwDk0kegFR2Psjbw4QhxbT3FbLhQRtRRPBZDVj92g2/a5VHdkA9HDI
         DITtJ5T1lnjUzKFNY/hj2jv1UxJwI9Xs+R3HXUdRPXgMFtutur5TV26GiYZC6IwDG1CT
         PWMNxwy4m8N3kpMg37vmHTO7nO+hZvIegInPMoVuODS77KvlIlj1Dm4INXyG+Fm4UdGb
         RzEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224669; x=1796829469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ql1lI8vf0aYsVmszpwFgG1QM6zQU2GqGjZtW58GuRgE=;
        b=xdSS0oqhtpQeUzq4ui0VTk3SCj1NOuAOZuCuVkYBlXttbcnCRvidR4UFSz1gI5UdZY
         1saothUxWEd3SSS8gCtbHXi+bv4HGd4IogZXJyHr1D6+9MbAwsvUgrj4r3RhrKJ8xJYO
         SLlJL9F5TAWhy+Bd19GyrSpiNlQPLSgLluVk0o7yJv49aW8UfDm+YLlaM6YYRFUaljjM
         zd2pDJsnXQvEf+WduARkD3SItvDw7l8iD0NTXoYYVuxL+d3GB2b06siE0xQfmFg2YkTi
         DUUV46J/SnUHq8a6ArZdG4v9SckLLlfXyAJwDALY7ascz1e5fEY++Jc+i7VDKNHP2hHq
         fm8A==
X-Gm-Message-State: APuU4Z/5HvILT+KSJwJwGSJZkyce9XAqLhQRV01ojCDpjKR3jsPSzdP4
	rfKd0WY7nL54Mk+eeZdlogA3H923ezLOehWqgG35ohbKWz2/8ALKPC+72O0CeYN0T98Qug==
X-Gm-Gg: AZFdTZfbHcIvOm3NQU5NoJca2VOVw25DxXN0ginPIQY605JlrPlvjZgLoekqztlhoMz
	lpTEaPzwB/izGk3DgemvkB35gDis8fQytcaGsqQ9Tngqs0IDqahbYPfXyB/8NpegSj+ihW3xxB4
	mTbTsHxABjO/cKy0VDwjgRa2FZRDI6mqOq6NPTexrjQjNcxVrh6fli6D8EMdUFOK699kD2X+ZW9
	qJTFPyNjIgKy1DnKJEd+B87KKENrqrwk1wx1Xky0iMYVRuWsvSmvAGQhkIUAoAX7h2uL+4HNJuW
	vPkz/QzFPbeStRYtCJ7+3EEZwyEEKkTbxLHnxz25ZgVZC75J5KzR4m6DUjuCjsv1/1nbXCd8quG
	XQQE0ErMf4Lbl7q4EdK42HEMpbMOVsG67k2WkeMPCZAlJFIui3Vs/IteIVPXwD2Tt+/9v4EBO9d
	A77GfPiazW7f39i1XUx3j4xwQvWC90nRNAAcrhCKKIf0Jj0KfIica1m3HMb0tow0AK36ufjChoE
	4Hs2hqQBZTW5+gm0arvI1xzj3OLfJsPZOZS1X4dtsshxv1QbFnwtg8SlYmJHcQIeBo3y59d6Be3
	5JsO7SWkghhEu8YEBN+/mnKGfG3l/JEw2lmV5/4nUq5C9xwHHkKslhfHpk1FSnhPLb0jvHkVjhs
	UR4IaudnoLwJqGSx8e84MlDT5V645ct8Ac4nJqNvkX7LBWjBF4hiUv60=
X-Received: by 2002:a05:6000:188a:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4abb2910440mr75813124f8f.33.1796224668448;
        Wed, 02 Dec 2026 07:17:48 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm27914093f8f.53.2026.12.02.07.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:48 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH BlueZ v3 1/2] adapter: Fix key_count endianness in MGMT_OP_SET_BLOCKED_KEYS
Date: Wed,  2 Dec 2026 16:17:37 +0100
Message-Id: <20261202151738.1146722-2-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202151738.1146722-1-nithibert@gmail.com>
References: <20261202151738.1146722-1-nithibert@gmail.com>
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

set_blocked_keys() writes the native-endian key count directly into
the __le16 key_count field of struct mgmt_cp_set_blocked_keys, without
cpu_to_le16(). This is a no-op on little-endian hosts, which is why it
has gone unnoticed, but corrupts the value on big-endian hosts.

Confirmed live on MIPS big-endian (OpenWrt/ath79): key_count=2 is read
by the kernel as 512 (0x0200), and the command fails with "expected
8706 bytes, got 36 bytes" in dmesg and "Failed to set blocked keys:
Invalid Parameters" in the bluetoothd logs. With the fix, the command
succeeds.
---
 src/adapter.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/src/adapter.c b/src/adapter.c
index 1ec1c70..7bdabf9 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -10553,10 +10553,11 @@ static bool set_blocked_keys(struct btd_adapter *adapter)
 					sizeof(blocked_keys)] = { 0 };
 	struct mgmt_cp_set_blocked_keys *cp =
 				(struct mgmt_cp_set_blocked_keys *)buffer;
+	const uint16_t key_count = ARRAY_SIZE(blocked_keys);
 	int i;
 
-	cp->key_count = ARRAY_SIZE(blocked_keys);
-	for (i = 0; i < cp->key_count; ++i) {
+	cp->key_count = cpu_to_le16(key_count);
+	for (i = 0; i < key_count; ++i) {
 		cp->keys[i].type = blocked_keys[i].type;
 		memcpy(cp->keys[i].val, blocked_keys[i].val,
 						sizeof(cp->keys[i].val));
-- 
2.34.1

