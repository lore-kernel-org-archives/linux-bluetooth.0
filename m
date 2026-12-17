Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528815;
	b=jrR1wJuGxPfZfMu4/ZGlWfVyWWvH+Ig1w0SIGUh6jEffgGGnFrZrmMZLinp3DwhHI6/2
	 iVVQlTGoF9eq5tu3OU7k4/2gRgqH6vn/LNMLRLrb6goD0RsWBFhYGuAYc61w9scAPbDgq
	 J+EpGdvE5xh2DwIJvLYgwgWEkLCQECSOd28oWADcRCvUMPkfH/Ynw6yhdYXUDsfvhAy/k
	 hstSZSYxv67+jkXXu6qN+6OBJ+gbsAn+0NzLO4uj9UQSkCAROHTU4LIsTY//vh5KosBsG
	 Ixv9IzGg87r4k6CcCAcJyjYrsu9Q6huRA2sTnnIHfyQXbfyS8ghtXObz+t99jto99Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nyQVyjcESEetGsZFIlzgvBMjmH0jst3lXm5f3pdgJL8=;
	b=wxH4HinVmOHk3HjLTkNsquuNyQX+SdZ+euj03i5+lOU8UnchX+MIHnz2uZkakM39qat3
	 HwR2nWu1QzLi7G5N9UOZYz3NLRaFZPfZ9j33wJ4lqDu8/oRdBClIVDFu8HxR57mTJDz+S
	 GhvL5h6uIwljdxemPIZdDpxCzZfARR6+Zm8c+62Ctz9JWNKRIrKPLk9XiC8nnxX0hCb0V
	 b6jBbfQZhDJQIvGnzt4M6KYJYjPhHIfoMfIR3Ugdbc0viXRBRKcyX6vkiLzCgurFMM8Yu
	 w8tbBnCykLHJbPxsf1fNCRxRMSS+dFS3Cpj/Od45uMifmRd81tfB9deZq2fhnjH85gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ky3344ZH;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7211606A698
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7211606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ky3344ZH
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a18a8d7157so267658241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528812; x=1798133612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nyQVyjcESEetGsZFIlzgvBMjmH0jst3lXm5f3pdgJL8=;
        b=Ky3344ZHtt0JnD9dc45d946h7zdMzSIFyX9/BuaiI00ochThtTCderCQxU3PCfYcLK
         uQRgFDwRCM0HRLQtUuYcERDf1iGJM7c9Sgf2fIpvjJXvWKzkCCqLyKgOB1s/D56MAyCN
         IYNl3Aka4kMDz0vNMlaCVd4iinvzKCU27u+Ew8xe4U3/KpKsw+/Q0qb7VQFjsRdmQFzY
         6gxBbwzvPqZiUCCHW6SCHHhzcWKVdK6zZIsDLqkadIoA1hyM6ic1eUjoOJUZKgnZuGHz
         sKiB0ww+NfXBflVL2y8zNYtWW6kiur2cJNhOx3dhj78DFt4cyjwD3m+XH7/B3SlHFjZk
         a7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528812; x=1798133612;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nyQVyjcESEetGsZFIlzgvBMjmH0jst3lXm5f3pdgJL8=;
        b=Gp3p+Cngj/REg/v1Ay12GnpiOAMKcKiGRloGd9c+kOQW6pBFOzf4sYAOPaySCaQuOy
         7qJu8YYA1250C9t5svsuDKe/xKSHhRBhXLIn4qrdxXh3XO/sm3OVQ3KOpNLs2hxJhKwF
         FUfMO196UTx+k5d9SNpytng9U4+Z9FYGOPCxQUF85wzRgai8VBLNfRZUC91zwt1MkIeS
         a9X5nbPK4padQ8n/QBoPjaI6qz39LDsS2jX9BTujfBuwPJj/X/fvxSx/aSF1/FXfY4m+
         FCW2q6nXskNm8ScvGsxzgEgN8vp584lb8Xx9foFNZj3VWfegD6t/nFvX/xjrHD3EtUEX
         p2Bw==
X-Gm-Message-State: AB4q+uH3WOENvwWvjiabJe0I4K+Ntk32E7pZaAwtkfrnZH7D3dOTzQPl
	DBTV8MmfsChyO2iM1E5hK63vxIi9ggrYPtbRe+54Y/l2fW8pRGY5vlG2ReBrVWMEQrE=
X-Gm-Gg: AZFdTZczIdA0vKdswluAT+JveVMdnPBoE2YMeK5JwWypvbIEixZCJ47i18a4+oDJEIa
	OxI+NzJjAS0GAq8UAqsmIfjGUpeZ3K0Ba/tkP8Cm+IY9V7liVz+AR13JtokGbbYNpEuPDMm/64k
	T/+iULKaY+XDPe15hWtiSv2RIaarVPlpaoE8SfudnUNuCJ//Rj5dGSEDY9W+bDI0cjlUXu1XwFk
	dSvPgbEZLcdFnzJ0z4NOK0ZngcJ8PpcXFVcxg/KbKaPPBD0kSTV7l3Zh/G1CNEqalmyE0APgyJI
	qpfuhxNGa3xPESnWb473VC96tBVRDie2OSNA4mJFSebaHBt2z7f9QrRLureNgE5Ttwv7D9Zypa4
	EWAzjK2OtPzP31urOo5uMUl+BlPD92dzxA8sOPUeOq+w6WIAweYZxcIzkWAzBZDbfkoC0XQ/N+Z
	HOKS86oT7/bJa8I+kXGRgymeLVi45RfZZZvZjvxaLvlZue+mSxXgOZ+bF2FmGbzIUg0Td8G7iKp
	Wsg0fGoTE4GczNBqdr72scfqif9+RFZBdw2K3fdTjoMNL1Q4h9M08vpikV+89Vj8+7GIj5X4XIZ
	aWx3AYQdfTh5d8ZYOjUH8cFVrZlfRAYzqlBf48i0f9y6AIAwm29X4/kWeVqHqcjN3+jvSPoeCgB
	ChekhjfprLlkUlc6Irb02vF7DC1BqsajhYDna3vlhG+A4zSUMjMn94OPo5vn18e/TSoG0tE1OJQ
	m5
X-Received: by 2002:a05:6122:894:b0:5f0:428e:585f with SMTP id 71dfb90a1353d-5f1bf8feeccmr1337894e0c.0.1797528812551;
        Thu, 17 Dec 2026 09:33:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b2e2307esm1538234e0c.15.2026.12.17.09.33.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:33:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 0/1] Bluetooth: Fix discoverable timeout handling
Date: Thu, 17 Dec 2026 12:33:22 -0500
Message-ID: <20261217173323.914199-1-luiz.dentz@gmail.com>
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

Expire timed discoverability before the controller goes to sleep so
that the controller and MGMT agree on the discoverable state after
resume. General discoverability without a timeout survives suspend.

The companion BlueZ v3 series adds two regression tests. On v4, a
rejected class change left Inquiry Scan enabled and the global RPA
did not rotate after two advertising sets resumed. Both pass on v5.

Built an x86-64 kernel and ran mgmt-tester under QEMU. All selections
passed: 31 tests matching "discover", 131 matching "Advertising" and
9 matching "Suspend".

---
Changes since v4 (following Sashiko review, with OpenCode assistance):
 - Reapply the previous controller settings after a partial failure.
   Keep a failed or interrupted rollback pending for retry.
 - Serialize timer cleanup on close with timeout-only changes.
 - Preserve address updates interrupted by suspend.
 - Keep the global set current after resume. Pause active advertising
   sets when rotating its RPA so the shared random address is updated
   and the next timeout is armed.

Changes since v3:
 - Restore the global set before other instances. Invalidate the cached
   RPA on immediate restarts and preserve the old timer on failure.

Changes since v2:
 - Drop the two applied legacy advertising fixes. Handle shared set
   ownership and use applied settings to build advertising flags.

Changes since v1:
 - Initialize the timer at allocation, serialize changes with suspend
   and defer address changes while advertising is paused.

v4: https://lore.kernel.org/linux-bluetooth/20261217161729.753473-1-luiz.dentz@gmail.com/

Luiz Augusto von Dentz (1):
  Bluetooth: MGMT: Expire timed discoverability on suspend

 include/net/bluetooth/hci.h      |   1 +
 include/net/bluetooth/hci_core.h |   4 +
 include/net/bluetooth/hci_sync.h |   1 +
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_sync.c         | 153 +++++++++++++++++++-----
 net/bluetooth/mgmt.c             | 199 +++++++++++++++++++++----------
 6 files changed, 263 insertions(+), 96 deletions(-)


base-commit: e3671e6b14eca4a112a8f4ea8bc6e43b31f5131a
-- 
2.56.1

