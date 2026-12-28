Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475205;
	b=tr9QUyH1tbui7tFJAsWBPBrSbfceZ3VCH/AJz8uY5YnSwXWqbqJOCa0oDkEPDig5NLKy
	 8iiS6UJdVx2TCUtozl1I2oE22vqxy7PY+FeuyJvHlIHKUj5PFh4naapfA8nQqx/DvkLxm
	 g6Ld0BDMiYMHSKl52aRXziRxOAS9K5rg60CkYaaoTmjBeT31oOvVl+D5B9gA7rDtdjJB+
	 BwUX4kc7CpvsmJdtRQn/xj1t46YmZ+6537elh7/ER10EOfSHIzqrOTeUWlwHVbgrVHvgY
	 TQrdfgedEV/4a9oT+1n9DeJzUnR0W9ROOW0zeUj7aPQ2MmFH1G170/yANHpPyASasGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475205;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=i7ml3r0cIofleH2aX8put3gZUPfYVR/FOz31u3VI9Cs=;
	b=0QzHRkFht/WSZRU7IcHRJzgbQqrAXIqdRcacjd3KAvi5xC5liDT44ZrzVbb+/ARfNUPu
	 OOwtbp1HoNn36SKYEVVDUHAOwm1uVz5N6owkfM2yruCaP5PZp9drmSwcYGSjWA1MSyH1D
	 u2JIVWffTujgAZ0rJgyQJ45wReb8dALWQlZMzTnhuVNSW5ylyPsWz5jSu6a6okfCY9jz7
	 wGH1MKD2UTwtbv5Mtr1sTd1qROxM6X6okEk3wSB9X0o5K6F1EbjuGVn/4DRgQMfl7JBy2
	 HvbHlZE+M3Tdngy/eT/ScqUNldNLNEL0ZliPqRRfkcQ4W9vlLkxsA+R/zcsRAQV1SAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d5FgASmL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC13606A68D;
	Mon, 28 Dec 2026 16:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC13606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d5FgASmL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=i7ml3r0cIofleH2aX8put3gZUPfYVR/FOz31u3VI9Cs=;
	b=d5FgASmLsSRBY5dcFGIelSr8LvoKfysf6ZhkYvvXmdBq5twwdh4+KJ1UN1mE/m
	h4jQULRvFyC32tKqIGPbPdXq0gAsybJ75xCn69qw8cuMZrQzy8U8yc6wJFQWEclu
	XN1OKazXzwXLSp9XcYHEtsz6msuN2gd48Ap3treHdN0A8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnLzqyjTJrIsvlSA--.52498S2;
	Tue, 29 Dec 2026 00:26:26 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: brgl@kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	jjohnson@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] wifi: ath11k and Bluetooth hci_qca fixes
Date: Tue, 29 Dec 2026 00:26:25 +0800
Message-ID: <river-v2-10-wireless-cover-20261228@163.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnLzqyjTJrIsvlSA--.52498S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcasjUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xP2+msyjbNxogAA3A

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

wifi: ath11k and Bluetooth hci_qca fixes

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

