Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608428;
	b=rR1OwZnofwjmakG7h+vYUfxVl7SkK3ZuZFzNpph6g2rv3v31F6YCpPeL/NIpFm01eMzh
	 Q7tMmb/RrqPVoQm+oOXJjXyEmX+M9UqkUsqU0yi8k4o7cT26rbkudE8ic/vz1S7Mf8YfU
	 wNwJ3g+djuIrFIBD+urliQdCsKKahNa36HaMhBYrgFOBV9HUWaDsoCHpk/6IPwnWiBqAd
	 znYag6ccZrfjlAEs6POguIr1XXgCt9AyaOGQ7D9EVu7nExaCKu1L2Ye3/D4XxmgDhS3hK
	 s+QtZlPIa+rQZVoYV23GGn+hog9SN5g7hFhSm+tqnP40yL1Nb7JUciT8OUqcIeD1oJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608428;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=SFVwTZPRrch7yUdsvjdmSla3Jdooc+hnNpk9oh2K5yk=;
	b=r9/ZfP8UFAAYQQDEI4cwU5/tPSulKnczVcbm5fFFgZlwvYyq8g0r/E/mvjvhwh1ZInXG
	 FEt80XtsU45lVIk8TyjQkIkcCBiExnFpI85tB3OnPYx78u0f6DU/6R4rOuhuPKSppbVLu
	 vY3uCA18Sewx1asRG4thOHtP6TCMJxkZEw32RxWwD+gkXeOibpjBBUSU5Jikd62oMC+yZ
	 rM+CGZ61KAZ1NdLfK4VrrYdFH8MRcpSu4bVxNFB3+J3dV5VqHK3Jgd32TNqvhd+k23xk/
	 bKyLwY6kAclHxwK/S7K5dnhjIxPykin1+c+9QltlGNrl86Tp6Pg/T5S7bJqLOtxmGpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E564606A32E;
	Fri, 18 Dec 2026 15:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E564606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeYM3-000000003aM-2wFt;
	Fri, 18 Dec 2026 15:40:17 +0000
Date: Fri, 18 Dec 2026 15:40:11 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Hans de Goede <hansg@kernel.org>, driver-core@lists.linux.dev,
	linux-bluetooth@vger.kernel.org, linux-wireless@vger.kernel.org
Cc: Nikolay Bryskin <nbryskin@gmail.com>
Subject: [PATCH v6 0/3] device_schedule_reprobe(): core helper and conversions
Message-ID: <cover.1797606332.git.daniel@makrotopia.org>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Drivers that re-probe their own device do it open-coded, from a work
item in their own module. This series adds device_schedule_reprobe(),
a deferred re-probe run from built-in driver core work, and converts
them.

Affected drivers:
 - iwlwifi: iwl_trans_reprobe_wk(), after a firmware error during a
   restart (patch 2)
 - hci_h5: h5_btrtl_reprobe_worker(), on resume of a Realtek controller
   powered off in suspend (patch 3)
 - btintel_pcie: re-probes synchronously from its own reset work; its
   conversion, patch 4 up to v5, is withdrawn from v6 for lack of
   feedback from its maintainers, and follows once the helper is in
 - waiting for the helper: the mxl862xx devlink flash series [6], which
   re-probes a DSA switch after a firmware update, and an hci_qca
   conversion [9]

What is broken in iwlwifi and hci_h5:
 - the work ends with module_put(THIS_MODULE); from then on, rmmod can
   free the module while the work still runs: the text of its epilogue
   and, with lockdep, the work's lock class key
 - the re-probe is not tied to the binding that asked for it, so an
   unbind while it is pending is undone when it runs
 - while it is pending, the module cannot be removed

Shown on hardware in v4 testing, an Intel AX101 with the stock code:
 - an unbind while a re-probe was pending was undone by it
 - rmmod with the work held just past module_put() by a test-only delay
   oopsed in lockdep, on the lock class freed with the module;
   unpatched, the window is the work's last few instructions, and no
   report from the field is known
hci_h5 has the same code and was not tried, for lack of hardware.

Patch 1 is for driver-core, patch 2 for iwlwifi-next, patch 3 for
bluetooth-next; the series is based on linux-next, which carries all
three. Patches 2 and 3 need patch 1 in their tree. Patch 1 has had no
review from the driver core side since the RFC, and a review or an ack
of it is what the series is waiting for.

Testing of v6, with PROVE_LOCKING and DEBUG_OBJECTS_WORK, and with event
counters and delays added to the helper for the tests only:
 - Intel AX101, Linux 7.3.4 with patches 1 and 2:
   - re-probe after a firmware error
   - unbind, rmmod and PCI removal with one pending: cancelled
   - suspend with one pending: ran after resume
   - reboot with one pending: not run
   - further requests joined the pending one
 - SmartRG SDG-9000 with an MxL862xx switch, Linux 6.18 with patch 1
   and the mxl862xx flash series [6], also KASAN and kmemleak:
   - re-probe after each firmware update, further requests joined
   - unbind before and while the work ran: cancelled
   - requests while probing was blocked: held, then run
   - crash during a firmware download: recovered in the background,
     then re-probed
   - requests made during device_shutdown(): dropped
 - synthetic devices with a managed device link, in an x86_64 VM and on
   the SDG-9000: runs of 300 random interleavings of requests, unbinds,
   binds, device removal and rmmod
 - patch 3: no hardware; Hans de Goede tested it as v3
The synthetic runs also hit a device links bug in the driver core, which
two concurrent unbinds of a supplier trigger without this series; its
fix is sent separately.

Changes since v5 [11]:
 - rebased onto next-20261217
 - patch 4 (btintel_pcie) withdrawn for lack of feedback from its
   maintainers; it follows once the helper is in
 - patch 1: a call while a request is pending joins it and returns 0,
   so hci_h5's resume callback run twice before the work, as in hybrid
   sleep, and an iwlwifi restart while a re-probe is pending both
   succeed (Sashiko AI review)
 - patch 1: the kernel-doc counts the device lock dropped while managed
   consumers are unbound among device_reprobe()'s limitations; an unbind
   or rebind there is not prevented, as for device_reprobe() (Sashiko AI
   review)
 - patch 1: a cancel does not wait for a work already running, as with
   __device_attach_async_helper(); waiting would deadlock on the device
   lock the work takes (Sashiko AI review, no change)
 - patch 2: the message names iwl_trans_pcie_removal_wk() as out of
   scope (Sashiko AI review)
 - patch 3: Hans de Goede's Tested-by names v3, the version he tested

Changes since v4 [8]:
 - rebased onto linux-next
 - patch 1: need_parent_lock is a device type flag since commit
   0f554506a3fc ("driver core: fix parent lock use-after-free on USB
   disconnect"), which v4 does not build against; the refusal of such
   devices tests the device type
 - patch 1: Tested-by from Nikolay Bryskin, who ran it under an
   hci_qca conversion that waits for the helper [9]
 - patch 1: Assisted-by dropped, following commit 1e035297ffda ("docs:
   remove Assisted-by references"); tool use is described below
 - the mxl862xx flash series [6] still waits for this helper, while
   its fwupd side has been merged and released [10]

Changes since v3 [4]:
 - patch 1 was reworked as patch 3/6 of the mxl862xx devlink flash
   series, v13 to v19 [5][6], which netdev has deferred until this
   lands; its history summarises the changes
 - patch 1: Hans de Goede's tags dropped [7]; patch 3 keeps his, its
   code being unchanged, but a re-test would be welcome
 - patches 2 and 3: Fixes: tags
 - patches 2 to 4: commit messages updated; rebased onto bluetooth-next

Changes since v2 [3]:
 - patch 1: use dev_err_probe() for the re-probe error path so a
   re-probe deferred at resume no longer logs a spurious error; pick up
   Hans de Goede's Tested-by/Reviewed-by
 - patch 3: pick up Hans de Goede's Tested-by/Reviewed-by
 - patch 4: rebased onto bluetooth-next, whose btintel_pcie has four
   dump workers rather than the single one the v2 mainline snapshot had
 - base the series on bluetooth-next instead of v7.2-rc7 so the
   bluetooth patches apply for their maintainers

Changes since the RFC (v1) [1]:
 - pin the parent device across the deferred work and re-lock it across
   device_attach() on need_parent_lock buses (found reviewing the
   mxl862xx posting [2])
 - schedule the work on system_dfl_wq instead of the deprecated
   system_unbound_wq
 - thread the series properly (the RFC's patches were unthreaded)
 - drop RFC status

[1] https://lore.kernel.org/all/anpxFdwNxk0XwPjQ@makrotopia.org/
[2] https://lore.kernel.org/all/cover.1786922210.git.daniel@makrotopia.org/
[3] https://lore.kernel.org/all/cover.1787185594.git.daniel@makrotopia.org/
[4] https://lore.kernel.org/all/cover.1787281239.git.daniel@makrotopia.org/
[5] https://lore.kernel.org/all/cover.1788783126.git.daniel@makrotopia.org/
[6] https://lore.kernel.org/all/cover.1791035885.git.daniel@makrotopia.org/
[7] https://lore.kernel.org/all/aqlPPyblTK8c6-zZ@makrotopia.org/
[8] https://lore.kernel.org/all/cover.1792203271.git.daniel@makrotopia.org/
[9] https://lore.kernel.org/all/20261025212948.11474-1-nbryskin@gmail.com/
[10] https://github.com/fwupd/fwupd/commit/e50c9e5ab39d31242e664efbbf441fd46d15a0cd
[11] https://lore.kernel.org/all/cover.1796941620.git.daniel@makrotopia.org/

---
Tool use: device_schedule_reprobe() was designed and first implemented
by hand. Its later revisions answer AI review (Sashiko on the mxl862xx
postings and on this series, and local runs of the same prompts). An
LLM coding assistant, given those findings and the threads of the
earlier postings, helped reproduce them and drafted the resulting
changes to patch 1, the commit messages since v4 and the changelogs;
for v5 it rebased the series and adapted patch 1 to the need_parent_lock
move. For v6 it also wrote the test-only instrumentation and synthetic
test devices, built the test kernels and ran the tests above, with the
crash, the reboots and the console readings done by hand. Every
decision and the final review are mine.

Daniel Golle (3):
  driver core: add device_schedule_reprobe()
  wifi: iwlwifi: use device_schedule_reprobe()
  Bluetooth: hci_h5: use device_schedule_reprobe()

 drivers/base/base.h                           |   4 +
 drivers/base/dd.c                             | 169 ++++++++++++++++++
 drivers/bluetooth/hci_h5.c                    |  43 +----
 .../net/wireless/intel/iwlwifi/iwl-trans.c    |  40 +----
 include/linux/device.h                        |   2 +
 5 files changed, 183 insertions(+), 75 deletions(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.56.1
