Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398560;
	b=qgxUEOkibnpqzA46M/gWDDdN6TVFLmmz/qhlz6z069cIJWE6iXv3HwtZEf+ljO9c1pZd
	 McTcjzmKmvM8AqQgkVHhIY0IydTlLBv2bSiDV8sJyjAWBinepiOOHbVfJ8GIJ2RxOZeiW
	 eTJaM1mzuo24Zx8JA3+PFYXskUk33r4dCdNXYk7fakUNZOwhqQQowdr8bUPDmmliuJttU
	 Euc+xZ3GllEmRT+3WMtamJrTzZQklTZ2QgP3Pz86/7ASvmCXH+UaJs0AnLwGo6/+D7emF
	 6e+0CyeSkiL1s2VVQNkfdoNkqywZvWE7rTEOY+kylDxi5K8yZBsBrVVNeVeBj7fZ3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/ptgaHsyuRDEFpZ4PfWnBnGrFzr/dwbOW5DtqJicd/g=;
	b=ATMQoB6qwgs6FLHgPz/Gwz9D3A3zojSdofmJqasnLUMhTwmmrodePKq36A0jfHFMqTAH
	 ln2uqemr2SGoTAv39QbWWhZ3uQu9wBDHh760ocrtRCCA29I8n1G5njROazW9GUPrTH1Gl
	 h7F2V8ZsNsu8jEtUbgvqka64ame2vH2hXQlpkUM80/Ie3wkYwooSRIf5b+ctoDyKpZBU6
	 zWAksJNME/TUgpeDxojSxeH9T6BSp0QUt8PRDKZX/8sGObek64T1HmGk/utBbijKYFsIV
	 GflkKqxRK3IlVNzBGVyRa0uDcncRtRhZsqYrWOtj0/rLinF7I8K1aufDiGDLlOyVzYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9cyR1eY;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F00606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F00606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9cyR1eY
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so250517137.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 07:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398559; x=1797003359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ptgaHsyuRDEFpZ4PfWnBnGrFzr/dwbOW5DtqJicd/g=;
        b=D9cyR1eYUCnbRPi3k1oiwXJWTPAivXGVzI27sJDh7Os4d+jx86e4KaCHHrki5bLrl7
         0OvhRCx/S5RtrFZwYPHZUfEZD7/G25mffe9N/9db1AVWdi1Vhaz0G61ZkQ47WpzriTVB
         AOdmyrclg3ePBkMq4J93dU/8b+MxBJ++OmF6FF/US6QZo7JMMN2ryzsKTDTguqXjQF9H
         kYa6eIbql+lDFYTanJ0UDipBQSTX59g7ualHeXIYebyzkaDg4Cz5Cqyp5l3vmRxgsJEG
         SfmwwzDPNY7LgTqL/FyoFWpW+dtopqmVUYLXH1iAJbB9lb59c6ynUdUdgeB+h4ALSYAO
         FLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398559; x=1797003359;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ptgaHsyuRDEFpZ4PfWnBnGrFzr/dwbOW5DtqJicd/g=;
        b=nYnLsK4zDy0u34i+6F9E/MXHVMFuZ5Zh4Yw38li9TX4G/edbQPFmgKXHzdpdhX0LVT
         uMOP4wre7/O/uP9ETk6//fkJQgawW+d9JtfuA1D1oUfo1vl9WSWvOolw0skAKLDwABJ3
         ujkRbiHp/lrOKCx8OKJfzuNbSzodaaZYbuBFZC+2M0NTRSonAQ6xcszcLNMdva2EAyvC
         5kJbhBElGmECTGj79wfVHSzTdTi7G5p5M1UsyP+GjbBJatOLL4Sn7WmoirnBaxFGgbCk
         +VluSwgOPk1nw0PAsDJZJpo+wdfaGlst3+o0Xi40hDexVfD3fspVu65TV68kDoDB7RbQ
         nzJQ==
X-Gm-Message-State: APuU4Z9qmp7WlcN4nVw3PMa+y9i2Twmzvpj+/562pOr30DkX32d1mZv7
	1fgukKqHQC4FYpFJs8otIHF0HP0Lbus0mMgKLEN0iPxuo518b/dpN9Oz78q8rypf
X-Gm-Gg: AZFdTZfVHLpGZqMb1f+WNomUOO9ycaZBLEjtR9R8G5B7lgiumACQUuid7UNR7tFH893
	9fehAnWlzo1yQRzpoqLl/qw2xmQz0LioAlgw2EG6m4kRuc7QjWQyGIh1QSMZgzTPzggjvB8Undv
	WiUgaQpK/8uVsHntH3rG0WKsO5zhl4orrAXNOD4UcRlecV/s9woba6cgZ/yY+bQNs4E3UJi5Y5u
	dUEMch1KHT/qlYKzAB4Q0crWcdcVoauVcdeBn1hHcKQ96f8U8vBKCOk2XJ/Vhs8bYJRAa21vPiP
	FqbvEZwo7XAKLlniFCus/gFZvOQSBZm66MkSHonvWvEOLGbvL6Q80UOkhaaol7sS94FlEasiH7K
	fcRNWZB6kbqy1dOlvvN3bMY2P/H3mJq1CAxg7nT/mCh5pmnH953ST0dOfqpqGXu89Uy/cQKjGEy
	yyW8CrX3FJz4g3u4S1EeFo7VNjfP8q/a16u51fN7DaMLux/Um63FpCpu3g5bujag+ypKnlzNrUe
	p02O4OZnZi7TW7YDYvmICFEJqXnANLa6dEXuhyAk7W6/+JbHaf2rNbmm2lwoCQena2UUrGJpvFg
	P1Izp3rzSeXJbF6Xvz5HfuQsagGqTFEu15okfpfWH/J8qlKjWzPKe+YRrCAKWFDu6DwPwZLWhCV
	/nVwf6wpmQct6lz/k/cd1lY6+FHx5L46ePm2n/DnK6S9I6uwMlyPVzEU=
X-Received: by 2002:a05:6102:424c:b0:7cc:2946:7f69 with SMTP id ada2fe7eead31-7daec741c5amr1848569137.8.1796398559288;
        Fri, 04 Dec 2026 07:35:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db9134sm1163069241.7.2026.12.04.07.35.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:35:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
Date: Fri,  4 Dec 2026 10:35:50 -0500
Message-ID: <20261204153550.1203932-1-luiz.dentz@gmail.com>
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

Enable the Intel PCIe driver so the kernel CI build tests, including
CheckKernelLLVM with context analysis, cover drivers/bluetooth/btintel_pcie.c.
---
 doc/ci.config | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/ci.config b/doc/ci.config
index 99d59c5d35e2..8bdb216ece34 100644
--- a/doc/ci.config
+++ b/doc/ci.config
@@ -114,6 +114,8 @@ CONFIG_BT_QCOMSMD=y
 
 CONFIG_BT_VIRTIO=y
 
+CONFIG_BT_INTEL_PCIE=y
+
 CONFIG_CRYPTO_AES=y
 CONFIG_CRYPTO_CMAC=y
 CONFIG_CRYPTO_USER_API=y
-- 
2.56.1

