Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561360;
	b=ApOKSn1Y/Kf1wQqBEQO2Vg0Yi1HfiTRn/oZ08E43Rsxrw/hBulTeUt28JhBlIdy3fpxU
	 zDSt+7levPKXAA5DAnTGNantmt7fV3OBojC6GeaNccN6w6N5Q04tdBACU6fZHqoEIpwsj
	 hU/UegGGC8zsQnRRFIbrkjW8WmdmhjiR/DFm6WYc5GYuybhhQRtM62vdMtehhXqkHcCrI
	 hZHLljuNwJ2a/ddvp4S6tzIA5UcxIJEKqu2x9tCCkNWl4/EClummktKfeLAVzfB4/Xecy
	 PQO7WrLc4+VlVVOjrichNvzizNWK2ZMZBe6+SiGZy8HDVK4+ToWJQO9vJPAv0d7Y2Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uvWtS9gbdtpaO89iwb9jx9z9pIaVGYRGA4yPDCtufb4=;
	b=ampaIv5GtKNfIT2gESG6Et0GwfvixfKehq8bpNRu/WIWUpiVOPIKkwbxPehEFeoctJph
	 g2dQBgSM8y4FAPxW13tQ/cDjiF6qdAH1mly4xCF+DzQTc/xUAJy2/pz8Ic6N/nwB3FQ7K
	 aV+G2W+5gYckGE5uuKPoiObHMpIpmunArYn/8OVYqwUNtHOjjEyd7JAQb+FKUipxkYMFx
	 xinPTb5Wl0zzkCfkW36oibZKW57bNLJX0/BYXApWjvf4nFA0cYY+QwjKcjyrv3bGn+g1Y
	 SRg55tfMSbV2qvVeJQ3510jwb+nJpQpaKfoMQiZrsEpbfJqwTcKyEE4OBugJCflpAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gETyGrYF;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4AB606A52E
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4AB606A52E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gETyGrYF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561360; x=1830097360;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uvWtS9gbdtpaO89iwb9jx9z9pIaVGYRGA4yPDCtufb4=;
  b=gETyGrYFW+ys0FLDVd29acenodlOFaz+5/lMkqR0UPRn15bgDAf/ITWz
   0rHH53dcQYG3X22+SgLA9wgULgmGt3G0xHRcm37ZbQ9PWzq5P4nakDPVJ
   26Aozt9H7vXdzDKRbDkhKUPLGY/n0Nyfw259JzuuKrLnBYPs3OVSxdGGj
   IOxm+rOTMcrRx1Peo4Or5dhIJmPJxPb6arAvVh+NaPxmrTm1fKFI2Javf
   nW7aLUYt9Ck9xjSCEOgez5OWvsfxig28XkcdL317f+jruzlUVjCho8GeB
   jjmM8sGg2MSTyxPpT8inUFkKjJ/2fomkWcyUubaYSmVmoY6nryC2eCmtK
   A==;
X-CSE-ConnectionGUID: q6Vgs6guQKmVT0VSKISP2A==
X-CSE-MsgGUID: CSF9K4qoTeWD//a7UJbdgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7514127"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7514127"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:22:39 -0800
X-CSE-ConnectionGUID: TdFW4TnNTwqqoOInDZCxkg==
X-CSE-MsgGUID: Ae6q8dL8SbSxf+bNpUh9Nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20257425"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 08:22:38 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v3 0/7] Bluetooth: btintel: Add FSEQ support to the Intel BT driver
Date: Tue, 29 Dec 2026 17:44:52 +0530
Message-ID: <cover.1798014685.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221090326.235024-1-aluvala.sai.teja@intel.com>
References: <20261221090326.235024-1-aluvala.sai.teja@intel.com>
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

Some Intel controllers need an FSEQ image to be downloaded and executed
before the operational firmware is loaded. This series adds that flow for
PCIe controllers, along with fixes found while working on it.

Patch 1 bounds-checks the commands walked by the firmware version scan.

Patch 2 validates the firmware CSS header and size before the image is
parsed or sent to the controller.

Patch 3 parses the FSEQ TLVs from Read Version.

Patch 4 handles the FSEQ executed event in btintel_pcie.

Patch 5 runs FSEQ before the operational firmware: it selects the image
from the FSEQ pack, downloads it and waits for its execution. An image is
matched on CNVi and platform ID.

Patch 6 purges stale RX events before a firmware retry.

Patch 7 runs FSEQ when setup starts in IML. The unlocker is loaded
before FSEQ whenever it is required and not already loaded, and is not
loaded a second time after the IML boots.

Changes in v3:
- Split the single patch into a series of 7 logical patches.
- Bounds-check the commands walked by the firmware version scan.
- Validate the firmware CSS header and size before parsing.
- Cancel the RX work and purge stale events before a firmware retry.
- Load the unlocker before FSEQ on a retry if it is not already loaded,
  and don't load it again after the IML boots.
- Add Fixes tags to patches 1 and 2.

Changes in v2:
- Latch fseq_exec_result in btintel_wait_fseq_execution() so the logged
  value matches the one that decided the result.
- Flush rx_work and purge rx_skb_q before retrying the firmware download
  in btintel_pcie_setup(), so a late FSEQ executed event from the failed
  attempt cannot complete the next one.

v1: Initial patch.




Sai Teja Aluvala (7):
  Bluetooth: btintel: Bounds-check commands in firmware version scan
  Bluetooth: btintel: Validate firmware CSS header and size first
  Bluetooth: btintel: Parse FSEQ TLVs from Read Version
  Bluetooth: btintel_pcie: Handle FSEQ executed event
  Bluetooth: btintel: Run FSEQ before the operational firmware
  Bluetooth: btintel_pcie: Purge stale RX events before firmware retry
  Bluetooth: btintel: Run FSEQ when setup starts in IML

 drivers/bluetooth/btintel.c      | 400 ++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel.h      |  12 +
 drivers/bluetooth/btintel_pcie.c |  52 ++++
 3 files changed, 437 insertions(+), 27 deletions(-)

-- 
2.53.0

