Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658561;
	b=SXzWBpnG+ChDfhnMdwOvGxIpke1k1PbY7TlxaSQoNQ3RCqaBNTAt/J90Jb6EoZfs8rrf
	 LnemuXpG0wIsF8wL0QT9XaNqGLgPKDhuzHo0viW/+klDdnfxUdufgxMfWduF+QJcgNw34
	 O7cNdmf+zBinACGxi6IF+ojx9pC3DYh05x89EeOiR9ziL9wBgqzIsgPCT6Ym9MXJQYQZn
	 nKwKHfAm6O6nBoHBUhqx++WK/9RqkRJ4B9NSbqDOUW63xIJkAQ29P9nA6SaUOQ19K5Z7H
	 T58Be16T9VmM6Embzl0j/s6DqMbo6zFCU+jQ0qQ7flHCGXGXYedoQjPMbgL9dgARjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Gi22q8vvqR//hGU7lAWb+ZwDaRw7Yf4aoNWIdhRMBM0=;
	b=qtdssDG1GlgCmyk1i+CAj1LEvSRrecmO6uDEWDnZ0glxPkpHKcVZDPwPy/DlTsJHDL2G
	 gGHLGrjnsgpY3w5/AEXTygxf+NWtaQbHiVfi+IS8cd3pp6Nc1LrAdGeUumtyEIc/IUcEF
	 u8v/nRBiLz6zD6llZO+870WjkfwLrxdpZxL6Cb3BpK+tWhKIJid0E1rmt2Jp4nz7EP9HX
	 +IlW3yqRmsCicTZiGO4axjH0dCto74oyytNtXBHPZyIqsCiSmt4nM6pyypf9FERP7zqia
	 3pTxcX7Q9pwPPffmh1dE6QyBzS8VsmS8zHw2QHmpKLRcWe6laFKWhc4EF2K7xhbBoSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnzFX6dv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0650606A330;
	Mon,  7 Dec 2026 15:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnzFX6dv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76E81F00936;
	Mon,  7 Dec 2026 15:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658561;
	bh=Gi22q8vvqR//hGU7lAWb+ZwDaRw7Yf4aoNWIdhRMBM0=;
	h=From:To:Cc:Subject:Date;
	b=VnzFX6dveMXwrwA6pFdCZL6okAf8dBhH44HxTo1rxXD0aYMekTCYN/i8WFuiAXl1f
	 0iqVwIdFskpMGU/H/l4RUA4mTKO0dPKCJAUcGdb41vpLtp/0C8kKbRDq+swe+PifMh
	 E0iYKB3tZh+UaOvcKu4FNrFumrtInGZE/YKXiiSquuR1tLsdrxUHzkgdP+zd+jU6Ls
	 IUHGpudJOeB5oVFHTZHhKuBO6yqpi2A/j2Cxw8/txCWGgWn3pE+qg1le7hgp2q37zR
	 wgrQ8/jwbiiOUTMTXApnC0n/cIs958LR/kXuk3j2YISfPYOB3jF0XNJKk4t3v+R/1N
	 K3q/Iqf2arBug==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Kiran K <kiran.k@intel.com>,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Subject: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across 6lowpan and HCI drivers
Date: Mon,  7 Dec 2026 15:48:21 +0000
Message-ID: <20261207154915.2417-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

These issues were reported by Sashiko.

This series addresses ten critical and high issues across Bluetooth
6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
driver.  The fixes cover skb header linearity checks, 6LoWPAN module
reference and device teardown serialisation, Intel PCIe ring index and
NULL hdev validation, MediaTek skb use-after-free, Broadcom device
lookup safety, and Qualcomm memdump work cancellation.

Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
Cc: Alexander Aring <alex.aring@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Cc: Chris Lu <chris.lu@mediatek.com>
Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Ho-Jeong An <tedd.an@intel.com>
Cc: Johan Hedberg <johan.hedberg@intel.com>
Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
Cc: Kiran K <kiran.k@intel.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Ohad Ben-Cohen <ohad@bencohen.org>
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>

Lee Jones (10):
  Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
  Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
  Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
  Bluetooth: 6lowpan: Serialise device teardown with peer insertion
  Bluetooth: 6lowpan: Unlink devices without allocation in
    disconnect_devices()
  Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
  Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
  Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
  Bluetooth: hci_bcm: Avoid dereferencing freed device in
    bcm_device_exists()
  Bluetooth: hci_qca: Cancel memdump work items in qca_close()

 drivers/bluetooth/btintel_pcie.c |  39 ++++++---
 drivers/bluetooth/btmtkuart.c    |   3 +-
 drivers/bluetooth/hci_bcm.c      |  22 +++--
 drivers/bluetooth/hci_qca.c      |   2 +
 net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
 5 files changed, 120 insertions(+), 86 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

