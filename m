Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528839;
	b=fZrOT42s/AeuCkwSY2UqCQOl2C7Jc6rRpMEy1K4r8j+fVXFl3wx7VFfSuDntmvSx0SGm
	 yHbN4bcUgtwhC3vv8S/H1Y8KE3kszlMk0/VChAh0IUwOWNxyCANTMt8u/5tprN5jKVKk7
	 CTEF0QGSvMZOZ6QoJgerJV2QqWY2F1+qoTgm87FkVkz9xQdUfpv1A4s3YhyRMbBUjD2v1
	 gFFcMbVq2slNEMT0Tv2pKjXtPbEziKOLNdy/DjfFwyUnMx1zbymphXJJjvmBzvR1elEdh
	 N1ixvso67ofZE687TkaVr9XbifH13eLnFblZTucpTewJ4OlMOrXW/+EqVTJCv59VNJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
	b=5UhaOq6IvKftB7vTzf0FIPeJlGsFPMpA1wz0bNmJa8c1VPVHvY/mUDLvVewgUm1VpbFu
	 DF7m9wxbNx9yJ5+xIV4eejkSlpt2v6rAeETpA/KoCGJGi/gU1FhyXNab4CREqf3Jk55av
	 vSKvb4NVHDuDaKKt2+BNUcVNPABqoRZQ12/QEF1y7b+TCYlGV/EPPq+XoqbCXDrMIrl4b
	 Xem/5MnO6PwUFxO9dRU4DXc8v9UeqAfd133jqmyJeglS4ZG0kXj9vO/oaI9zO2F+dEJxO
	 1CGCEEAIHKZhrmkyop1L82a7rJeuPMl2Z6W3eYAkS+dVRUT1txXIoZQEG6x86N0iRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUogD+b0;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8278606A695
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8278606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUogD+b0
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f0394b923aso560324e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528838; x=1798133638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
        b=tUogD+b0S9YpnBZZssEnDEJ+9SF9FwMzv4BapwsAOvnrPtr2L8Z42iCUxaSKYZF0MK
         VEqaH+QsHUxtx15u24YsP+U7578/1fN7cw8yTm1XKrB2pPKQeRa45jri0pTOYQ37vCBZ
         ziPVqBr9F/TJkjQ/iGY47xmp1+iuae1qzvEzPTLq7SdoodH4wbat5mI0FsfFhPdMGhCI
         A70P6lS+KAn2/pKwzZHwTJk/xMPK02vw0zs3hF6hKIIrmx043UWhqcIdzYIRT2+TX28U
         Rn7mPIA10uQCJA3JPhMJxbEVC7tW059j8iQG4thmhHvhKikWufJMmeFPFY7vGzg8TpVj
         bpYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528838; x=1798133638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
        b=vbsmmmHOH6nsnwlfv46NDZ0fxgCVfRnMPrY1EpYgNLoxGFDKwa3FMWmJD0AYJnk8du
         Md6KC5M3zYFCgrdyUUNxLKY3UNQ+VVt75wtNWp0qNcls2AV//yIDOy7nT37liEgNrgHX
         mQUXiibHRZXiat+UcAtOfWzkT4MCjz7d+WCdEdsrhZbMIKTbCmln/P6C58oJbPzrAWNP
         eI3cQPwI0cWuuhaWl9fKSCD1eMfamdtU0v4X4B5Xduyp7DEbWVqDQ/sEECPaYLLR6t9D
         2GLRbs/tjnJvrk8t2iVY1KRHKsIxDKf4Fm9QZfwKTazcEi5rmr28CJGu/GjaU6a3h2LE
         vNCg==
X-Gm-Message-State: AB4q+uGVpCbk7sINszcpKO/0zvhJQTKJCYre6jRgm/xuCnn4pT0HHHxq
	wAOf/hnBiElB1kELeH9b/CTrBvieVMCipeqzveG91n53mIXTFsauH6d018lfv8ORjAM=
X-Gm-Gg: AZFdTZfZd7VA6gepF50Vsp1FB4roJbIMkdV7shHNvXRNXQ0MDpV+2Mu+/YOeoLxS2wB
	WUAkBQw/F54m3I+pBHVeYclxaO4AIS/f6RiyDtx/sau+CqsgbMTATbHY5hPKPNj4q32e9iMXfEh
	Zeon86XPjWkVD6i5IkMyjqMEq2phQsoEXI75yvZBEuN6zRlXcvGB5oEJ5rWqzco/acqPeTIfvzr
	VF70mbLgJon9SzfhvjKbp0CMihzveCPPeClyyhNN6p4i12GplinIrmSB1agSYDlWTPhT/COaKp1
	Nl6E2jo+Cy69VHH+ZNBKhc/IuLmGCJm3rD+tFmvzvxZHAdB25ezDx5j8sO/gIptZX879TLEJGLA
	LT4DfLO9GAgZz5bShY8sOM6+twHDWlnB0ImilgSV4SA1qSCdsqDtlVElqZcunZlNm627T7Azyj8
	8wb89yJER5G2Vvo0F3hG+/ygedaBb6tuqzN6PZrSc4aYVk0A5Uqoy6d5xpTR9EkShwQ1IDIM1Ti
	cDqV0fNZFtKJHIiEyFTD181fmWFXFrCEgiZn1sFZwVrAJ/EdS4/2JjEztxuuQGmUBeTWKu0P/PC
	f3pjEyOq3cmUv6yuSMhkCwUK92zFpesMM15WLnpb1daNMHb+OqX1C0XcjoVz37S94/ed9e4DuyL
	U7zAhwzJCOF7f++ru/k8YfIyA/YSPiPWeEnF/XqvlYBqDVz0HQfZXWqzu9ioeEYbnH5eX9SxPUj
	sJ
X-Received: by 2002:a05:6122:6611:b0:5f1:7ddb:bebe with SMTP id 71dfb90a1353d-5f1bfb415bbmr1536667e0c.7.1797528837685;
        Thu, 17 Dec 2026 09:33:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1c13f8aa5sm551557e0c.4.2026.12.17.09.33.56
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:33:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 1/6] doc/mgmt-protocol: Define discoverable timeout handling on suspend
Date: Thu, 17 Dec 2026 12:33:42 -0500
Message-ID: <20261217173347.918467-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173347.918467-1-luiz.dentz@gmail.com>
References: <20261217173347.918467-1-luiz.dentz@gmail.com>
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

Specify that timed discoverability expires before Controller Suspend
and that general discoverability without a timeout survives resume.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/mgmt-protocol.rst | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421e3a5c..3de5b1380744 100644
--- a/doc/mgmt-protocol.rst
+++ b/doc/mgmt-protocol.rst
@@ -387,6 +387,14 @@ Timeout is the time in seconds and is only meaningful when Discoverable is set
 to 0x01 or 0x02. Providing a timeout with 0x00 return Invalid Parameters. For
 0x02, the timeout value is required.
 
+When the controller suspends, a nonzero timeout expires immediately. The
+controller becomes non-discoverable, the timeout is cancelled and a New
+Settings event is sent before the Controller Suspend event. Resuming the
+controller does not restore timed discoverability.
+
+General discoverable mode with a zero timeout remains configured across
+suspend and resume.
+
 This command is only available for BR/EDR capable controllers (e.g. not for
 single-mode LE ones). It will return Not Supported otherwise.
 
@@ -5336,6 +5344,9 @@ Controller Suspend (since 1.18)
 
 This event indicates that the controller is suspended for host suspend.
 
+If a discoverable timeout was active, it expires on suspend as described
+in Set Discoverable.
+
 Possible values for the Suspend_State parameter:
 
 .. csv-table::
-- 
2.56.1

