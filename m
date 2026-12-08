Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731008;
	b=FMcvwvJ1HLsxIaYzDx+U8rwZKgBAFJmKr3/ardz57K2SdgrvrRKHhaflGwxbw6Z9xRMH
	 q9UeKIoZjp51huo3OaE1fZ+IEX10OP43kkDElKLIST7V3+PBaf30rbzVaCh8LjuzHtLcN
	 CWucrFcXTIPAj7Qpw1dxzaMVZcqdWYzhpypGntK2vVeoSNTGbI4/TjHO5DqbWoIUDPB+w
	 vm3gaIRGQt9T9/dFDaDsI96yV9cR/qogkPtokcUQBQqD+5W38L8v0cCPehafeq0KQYdhD
	 qR7vfuqyrA+XRB8SgGanqJQnJjReN5k0x7yNG1zegu2NUIO8k5Hnut9ij2VLXYGnqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F01vv9uiGEc52Cl3p6m+Qr/UzI+uAIbQkcenRsCBk+Q=;
	b=TzIXwbXqlaOc4sdcKtpv9vsFTyphnOmhgo8Mo7LJFJAoxCDN15vJtFR0/6olWYyw+dsw
	 3khL52MicrwhZIjOq0Tjxkj9TYsAay9gXFgWNtHWLe9NyZDyhqIhg4rMh2Nf1+VDBr/1V
	 eHpRCgJ6takmPuwdnjKsuculv93zHNPSTupiQhD4lHmMTKYX+MDpFZfJqq/mCwzFiVqmx
	 FJBt4wwbqM43oTuvO9NFxN3MaqaUuUPFmk67kzzWQKWJUekaacbm0ALEV3wB6gmqHpLpU
	 jDopn6gq+WDPiJe8XCb+TePAtBlh/MisTvcqucmcsFI/E40KwQMjX8bQyrNrDgtsiug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQPYCxmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58AD606A335;
	Tue,  8 Dec 2026 11:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQPYCxmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78521F00A04;
	Tue,  8 Dec 2026 11:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731007;
	bh=F01vv9uiGEc52Cl3p6m+Qr/UzI+uAIbQkcenRsCBk+Q=;
	h=From:To:Cc:Subject:Date;
	b=RQPYCxmjtt71rRVf6zFECn5IodUTCo6UNlCU5z/Z+WBztbJOzhbIW7Sxs2I00/AvP
	 QwoVg39gGtI65/3SuHc0Kx4GgCnWkExoHjujXhWxD/LZChgCZZ6tVZeo/hZkyibBHN
	 +fcTl7E3B3B0n9nDmT1bXc6JYib3Nz+kQB85jqS6zcURjcXmTL3D97+Z5UypfE1vsm
	 PMphs8VCpcpeIEHLp/VTsTHSij/YL2hpjPOSWoK3YjYIyUiwpqpDvcU7s3GqWdcxYf
	 o4bdc3K3OUF0b8Q9UnXiHV6DDQFcbYAn39/Ukb9ufJbEGE1AubCTXYLcQQUHghdOLC
	 CXNWJf8IHKjug==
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
	Arnaud Bonnet <abo@medichon.fr>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Kiran K <kiran.k@intel.com>,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Subject: [PATCH v2 0/8] Bluetooth: Fix 8 critical and high bugs across 6lowpan and HCI drivers
Date: Tue,  8 Dec 2026 11:55:51 +0000
Message-ID: <20261208115641.3436920-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

v1 => v2:
 - Rebase onto latest next-20261207 (including bluetooth-next)
 - Drop v1 patches 3 and 4 (superseded by commits ebdf7346596b and b8897792d795)
 - Update disconnect_devices() to set entry->closing and cancel notify_peers work
 - Collect Reviewed-by tag from Hans de Goede

Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
Cc: Alexander Aring <alex.aring@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arnaud Bonnet <abo@medichon.fr>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Cc: Chris Lu <chris.lu@mediatek.com>
Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Ho-Jeong An <tedd.an@intel.com>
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

Lee Jones (8):
  Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
  Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
  Bluetooth: 6lowpan: Unlink devices without allocation in
    disconnect_devices()
  Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
  Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
  Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
  Bluetooth: hci_bcm: Avoid dereferencing freed device in
    bcm_device_exists()
  Bluetooth: hci_qca: Cancel memdump work items in qca_close()

 drivers/bluetooth/btintel_pcie.c | 39 +++++++++++++++--------
 drivers/bluetooth/btmtkuart.c    |  3 +-
 drivers/bluetooth/hci_bcm.c      | 22 +++++++------
 drivers/bluetooth/hci_qca.c      |  2 ++
 net/bluetooth/6lowpan.c          | 54 +++++++++++++++-----------------
 5 files changed, 68 insertions(+), 52 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

