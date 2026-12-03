Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321694;
	b=hDN1PtKmDe4PgAcXMtDFOXsQC5R8reK9z9NIIyS3ZKiL7vu0op7ozEFDexjHQeNZwJjr
	 JdlK8FTUfdb9rVnOr7AoWBlRaUxEvfc3Sm4JZvKWgWX0rqtspdMTg/tGPc/ox58AfrXOk
	 WdBJ31bWb73/bVQ0iEFfPUma1b0SExIklG5+hWwNH61cMROmCN0252BMnpZwm2OIEjwqh
	 mzDIPIKsoT7SiBXP3q4H/XGF6RmSrfI5Ppu2O32dW2Ut9Jcp1wyKy/AG0bZ1R4zBE0Rua
	 tcOuB9M+vlb4PKqqPb0Q1hGRW5jK9T0t4w9y5EYgXQE5sFoAb9R8hmf1IJLCyI1O5Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Uh/4/2oC+vxnJhXIQ1EIjCDmxUVYk1L3O6WwoxzNBmU=;
	b=dH+1LI1wAtJPTHXEHkYzG0S6NpvECKd/Ro7buhLkSIYNCxCWIDlODIpMY84sh7lms9AT
	 x2CZ5LD66HPM4vmi4oDhwtZP7rcX9+gVk1SqM/NvHnvLgdVxCQbg1E0z/rSkLvwQEAKI1
	 82i+fw2LoXbRHjQV17lmjqIEsKctHSWTRVD6/xHaiVwXDM4h9r1GyiVE2kK++Hh8wHgGC
	 T1DPlcOJYI67Sk012GMi0EiDJw6Bua+aMWaSFPgBm1e03O3erVQfkT5K8rJoA8VZsGEi1
	 MUIfZzn46x04BQdmD+WqjL8/aeiteRg3Lx+PrvWIqOFN9f9sZiPLlfqAQ5fPDGLXAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBndfYhd;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6997F606A681
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6997F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBndfYhd
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5eac6c5f927so11605e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321692; x=1796926492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uh/4/2oC+vxnJhXIQ1EIjCDmxUVYk1L3O6WwoxzNBmU=;
        b=OBndfYhdG94x76EfigS43posxHZEY78kb3TiDeVuO8ZlJCoaN77BcH6b/Vn5eWPW6R
         +iU9CRwANeT+DPyswx000MhhZJm4DLo3ZX/VFOh5q3Zr6HXJxt5hvMekjqcMT9syCKjl
         +J/4PQ0IgrUqhkKplb0O9LGSpuQYu0UMiKNQwul2kJn+ETYEHcyZH1SlW41BlovMH51y
         IVqLRsGvpv4RsRnE1mV6fR5ig7Ky9c7IdwYHZq+gZc/AkCj497koQg73sBbeDMZseNGO
         Q82DQSL+15f9dVlCpkAU7xbuH8GjllpAlzO0ISRwTAOGuKU6AZ9CgKnscXgbTppqHePg
         bBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321692; x=1796926492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uh/4/2oC+vxnJhXIQ1EIjCDmxUVYk1L3O6WwoxzNBmU=;
        b=J4dSsj4eYgOdPTDwCYk76E0GkxyJTUuNHed9dLLyCXzwXA5KRTLRjbSoOGiC5W5oKa
         thJ5PHsjefccoVFa4BpUWNwTADCuxO+pziDr5wgTzcZdwk5a8SXI4DtWaB3GP0qG6Ha7
         QfMBltQHWms1RTn71fRW7yuv/B1ij479SfaG3PdokjgHBnra6BLHy1J34nVey9MJOOP+
         iA7MSM081mPR/88ICCrYc+Di4IQ59MdGdsPgyqQFF6tcJijEj8YWt27lPqxIEWGM4Pba
         9dQjZymx7/M//a0wgp61IgPoh3HLyqQ7PiiNiPWDbfZS6kLb6AlfvXALpODnS4g/OrPT
         j4PQ==
X-Gm-Message-State: APuU4Z8RyMQoNyEE55+vow3H+DAvIKjeh4DtB7Td5TXWsKofGfYNOLyI
	HxYPaFVihS8do05GNH5T1RMtQYr1gCSjs6Kml8ec01Jq5XhJxHbTAtkRBshKqn+d
X-Gm-Gg: AZFdTZepYTVU71Kl77AIxnJEyhNJ6muWEHdts1a4h1gmj67AEN4kq6SissHLoYc5ja3
	xyL31PVhuGvX6qPLDsdUL9dTh7RrTzYe8/NIeggMz64m6s+IFhtVWNZVEDLuQjNX4qM3DAPPaga
	cE5pIclbuKr7muY79ezzdbP/n1WCSd2CN0eLBrPtJx3eWBcc4GMG0j029+9UlvnFxBS5aSXMKig
	C6EDZlr+dCv5VzCXe+2jlDu4RkE/5vv6bDXl57E0ll7nHTk0TEXoVrt4a+9pft8deuxSPl2bS4K
	aHMfL1OiiwP5aKx0DTAZj5U3FkwT7268fmapWlVsiwBT2ToxtKiLy9prM54SUt7QbldZojuvk69
	dTAaGtPqddunOojBJLSer/513nMfttJ0vDZ6JI+CJdPFtpU2EVqwqPdtSf0+ygQsB3tp/Txwh0s
	MT/E9RhnE/SFoMmG6+Xy/XJ1eEhxdI2fva4rAtEPkIAvLqM/1J2q7a8Of/CLAt/XD32u2oTcHWm
	Fx+7Q1EAolulIrUwd4yI8lUczTgiLCsIkp3pMKS+Aqlq4YaHKi1Dq9NBFrgrl1t+Hxq0sS7y419
	dj7yebck4NTaeGDzrkCOu1FpfPpoZGyhCVYA+p8LjmHHW4STQzIOcYqY+duuVPMN7aj1QI6hYLo
	gJPlnyisJM+PxkNGsUdYHBb2lpsBz3eQsDkb3x6nFRxNs1gMHb1bRTVrwg/iMoSibtNQYj97x8J
	fo
X-Received: by 2002:a05:6122:9003:b0:5ee:b4a:681f with SMTP id 71dfb90a1353d-5ee8af6c710mr29393314e0c.20.1796321692237;
        Thu, 03 Dec 2026 10:14:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b653081sm42438243e0c.16.2026.12.03.10.14.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:14:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 0/2] l2cap-tester: Add tests for changing LE security with SMP pending
Date: Thu,  3 Dec 2026 13:14:40 -0500
Message-ID: <20261203181442.774979-1-luiz.dentz@gmail.com>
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

This adds emulator helpers to hold SMP while a security upgrade is
pending and to send LE credits from the peer, and l2cap-tester cases
using them to check that credits don't resume an LE CoC before the
upgrade completes and that data received meanwhile is not dropped.

This is the companion userspace set of the kernel set:

  [PATCH v17 0/2] Bluetooth: L2CAP: Fix LE credits resuming channels
  pending security

Without the kernel set, L2CAP LE Client Change Sec - Credits fails with
"Channel resumed with security pending".

Luiz Augusto von Dentz (2):
  emulator: Add helpers to hold SMP and send LE credits
  l2cap-tester: Add tests for changing LE security with SMP pending

 emulator/bthost.c    |  57 ++++++++++++++
 emulator/bthost.h    |   4 +
 tools/l2cap-tester.c | 179 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 240 insertions(+)

-- 
2.56.1

