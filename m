Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730344;
	b=tRBD3MX3udDjmqfZyTn8nDxtIqyl7L7lCrXGop0EIVZ3v5st2X4SgT6pKkcecJ5YR1v/
	 c3CfggrlF3Ba1jlLykgXeIWqmZudM5OYkmZjkyTAjVvTc3h7FIn/Cu6AtWB9R0qwrzZ4/
	 old88APd3ceBA0WuUG6KGiw/8b0qBZodzqqFCq1jY6SFGiaHB3V4K7d00G3WJn53tY92x
	 vsakmELhMKzgw6kjQIVwdEU1pqpJUuey8y30ATe1UXTwfiinxKse6ET3ECsrWMPfM8pcW
	 FMWF8l5J6elH9wGn3agh/LOnZQD1Wss9Mvl3NfHwgL/tzfNofXf3xkQglhuq1+8bGqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730344;
	h=DMARC-Filter:From:X-Lima-ML-UUID:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PsiaDSowPvQhKLByqi38ueLBcNUVqxuhqQXOOWmUV7g=;
	b=LdY2xtXuDAf6i4N/RquQ6oB5LiWNAYUHqcNPhNeXSZw1H3k6trUjA7XHH3kaWthK0P63
	 ncGwnlkodcdK1zy5QrrT6FJrJj5g2itnOd/GEv1s1MLz59eYmnPtfCBDuyKOVTwGeVscB
	 uHxR+BTmtVg4k4qgS+svhEoBeYEjJyWJQQLGCiFwGK83B+6AQyxju+mRRj3GQdiqgeX4b
	 OTAhjrOaKvH/z6XhrzVVbyM91tVbbwo6a7CriY60VtN2Sm1xc4LuRnhh1HJYAeM/wVspk
	 2bqfdMLsJZQcsuiPlsnU7VM8OYRa/BdiaqWGWgvBzoAY0EEl/NlQ2eIWp3tD/8ANGnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=cZnWngzG;
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5BE606A32D;
	Tue,  8 Dec 2026 11:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=cZnWngzG
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: 06b20ad6-8070-4a19-a5db-9c80fa0e9bd5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796730339;
	bh=TjOCzUksY529pWthJgTSrvmXH9wojIqskS1M3hdGpQM=;
	h=From:To:Cc:Subject:Date:From;
	b=cZnWngzGsLrsvWidFa/wMCtf+uf+VecBdkuJ4888N+Xag806KKxIlx1sCgccTa6g5
	 OcRzMd7ySlaN2qDEqDI/9x+XZVUfZWi0wCdZ/2Bh1lXxmzgdermALluQtIH+zNpLjm
	 jUjDqO/XQfwZj+OIGTsCzjxHOJ+9Y70MUXSpGRGA5otKCzBCGCFTX1g/+b/LdKnOSA
	 pdTDjTwdxjILMgDGs2Z2Za525GfFLWjS3xQ7uKTgT7pQ8gE1Afk1LyuXes28pUhPaj
	 C3SE2XtMYcaCjmObUutWx0C8+AGMSxNOpq0JFdYj0ZYqTucvm4yidmsuxZDcK1SPAG
	 EJbCycVuJBOBQ==
To: sven@kernel.org,
	marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: j@jannau.net,
	neal@gompa.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Raymond Berger <ray.berger@archive.org>
Subject: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
Date: Tue,  8 Dec 2026 12:45:34 +0100
Message-ID: <20261208114537.148960-1-dev@deq.rocks>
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

After ACPI S3 the Bluetooth function of the BCM4377 comes back without
its firmware. Patch 2 probes it again after such a resume.

When the previous controller is still being released, the re-probe
registers the new one under another index, which runs into the probe
return check fixed in patch 1. Patch 1 is a fix on its own and goes
first.

Because of a hardware erratum the driver keeps ASPM disabled on the
whole link to the Wi-Fi and Bluetooth chip for as long as it is bound,
which holds the CPU package at PC3. Patch 3 disables ASPM only while
the firmware boots and restores it once the firmware runs, also after
the re-probe from patch 2.

The Wi-Fi function of the same chip needs the same after S3 and goes to
linux-wireless in "wifi: brcmfmac: pcie: S3 suspend and resume on the
T2 Mac chips".

Tested on MacBookAir9,1 and MacBookPro15,4.

Changes in v4:
- Rebase on bluetooth-next
- Patch 3: restore ASPM when the probe fails before the firmware runs,
  keep Sven's Acked-by, the change only touches the error path
- Patch 3: the commit message says only that the package no longer
  stops at PC3
- Add Raymond's Tested-by

Changes in v3:
- Rebase on bluetooth-next
- Patch 1: shorter subject, add Sven's Reviewed-by from v1
- Patch 3: add Sven's Acked-by

Changes in v2:
- Add patch 3, keep ASPM off only while the firmware boots
- Patches 1 and 2 are unchanged

v3: https://lore.kernel.org/all/20261127132501.262651-1-dev@deq.rocks/
v2: https://lore.kernel.org/all/20261111120248.21062-1-dev@deq.rocks/
v1: https://lore.kernel.org/all/20261107154839.89941-1-dev@deq.rocks/

Andre Eikmeyer (3):
  Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
  Bluetooth: hci_bcm4377: probe again after a resume through firmware
  Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots

 drivers/bluetooth/hci_bcm4377.c | 103 ++++++++++++++++++++++++++++----
 1 file changed, 92 insertions(+), 11 deletions(-)


base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
-- 
2.56.1

