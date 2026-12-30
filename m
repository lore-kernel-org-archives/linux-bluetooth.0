Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630887;
	b=VC78H8DZ1gfrOqh/yHCTSA/QmJ5Tz18Mhn+9vacJTQA+DzQrfN/Mk29U5JmJjPzNLDDt
	 iNh/us3mK528riTUQCAXvHDyXgHVBowP2VmfPl4wUGRAw9DYrnmPUWNnFEbDRMiyrpHed
	 Tuyl7rVXdnpHr3G33WpL3lVWA/urYHSTQphgwQxZewK2mvmm5G651M7fG0/HWaVOhQj1u
	 Wla9NwPNvJbU5T7NJywX+anBZ/UuIWHtvlCDux9nMQ19RxDETHXeOo1Fi08J+phb3cxzn
	 L0do2I1dPK6QHA6jecgsDxZCVAdMeUePkHq96w9Zm9cZthE+TGt7BNSamQ6HLiS8f+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630887;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=JqWUZO9g1g5tUXWn8Gvp4HI58uAOjuRz2wGtqoTyHBU=;
	b=NWDnLyl2Etq5I3xRit1IriEyanXxdG8+097czo754oAeG3hLSsnT3OlPC2Gr+N7OmSpF
	 /FaUW9KJvp9If2MibSJlRnFh0F2CdbK1XN7jyZ+uIeZX6LA35DZC0MLRPRIDse+jwZWVP
	 2giiLvHoemKeb+P6NYrX/IVvtnYy/rirngaubfWe2JtYOFfRzYXc85z9dEmahTamRIxh2
	 ArjAnCh9UuZCioYXfRO3NN/JKBeFPEABM9gqrf6OKXtVCbKuTlCGw5gZTJCjen1AR3dlJ
	 hF7ilfBRr/ub+VJtJIneOz9AzucB/4HrHH2MJWZg1KsGWWeUtSXmAoyK47LK8/lKN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07016606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 11:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07016606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid02-cd.amlogic.com (10.98.11.201) by mailsc.amlogic.com
 (10.8.11.35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 03:41:10 -0800
From: Ye He <ye.he@amlogic.com>
To: <linux-bluetooth@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] Bluetooth: hci_aml: prepare for Amlogic W165S1 support
Date: Wed, 30 Dec 2026 19:41:01 +0800
Message-ID: <20261230-supersede-refactor-v3-2-ye.he@amlogic.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261230-bt-aml-hci-aml-refactor-v3-0-34f2cd41c7d4@amlogic.com>
References: <20261230-bt-aml-hci-aml-refactor-v3-0-34f2cd41c7d4@amlogic.com>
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
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

This series has been consolidated into a single series together with
the W165S1 support patches:

https://lore.kernel.org/r/20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com

The patches are unchanged. Please review the consolidated series
instead.

Best regards,
Ye He
