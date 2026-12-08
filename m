Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755307;
	b=01IaKszMGgaiqkcgzf2GXIoFhO1/AqmGfixP7VEVQd4gKwQHCVAME/OojJX/m7Bz5n7t
	 hQHAb0voM5QlMVPvVjQP7AuTW8cC6Urn5OzTkrabGcCMCihfx+T7Fz80iFOB0wyWEZdXF
	 orDMhsQ++dBWK62JgHvCm5QCacrbPtbOeg0mGx5OWotBUnT/KgZpPPC7nqjzLQLljOejH
	 VdMPIL6DV1jYnDrJISybt3vxrcKkT7CgTNwOh71M/C6yM+Ia8G+ltQAsNUJ+1GWhbHpM1
	 24jeypx7vTsI3qR7Fx90Kg+wz2NtroDompeTmq5qlxFIFS6RraNmyzFmxAsMzEvbAfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755307;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SVjp7Ow1iTUMGbCfngAXgwq8xrW8dIbo7TMObxCe1n8=;
	b=fXK+C9juO7J3HQsdBwgUJsQ7hr088SWzBJhX8XjGNhsKGjBGCTcNdUhBMThcVtQvVC5u
	 kbBEex9rdhqfxvn7K6Z9DYmzSuar/9wC7D/wKvfM9Ba2X9ps/vQc0bJEghOsoWv4mTcvM
	 bmRsbs9aLhmu35GNIfzPHN39gpUDZR+sd8liQMc3a4jHpA6tn4J5/EqcVj3jgVOK5aZzX
	 xPyzwoNPJvBmq9UqpUEyeQ/WVHRKFZI4bN5a3jrLmyktShPnnzI9b4b464wjkggOYR7Bt
	 nJ42RhaA5OjOxJWD2mctb8QiUNsUj41hnWkadbSbRNM4OtTi0aWb0b4pGlEGOGyDbGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R42dh9qb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5250606A333
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R42dh9qb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796755306;
	b=bvWbWUxVZSuaUcH69MaUfg8yxxy4pSQoDqKrLurRnUrwP4Fw+zHNFvhzG77UPYIytpAR
	 b1naBSljImAWu+mnbE2kl0QURo3SYf5JV9KJUlCYltcK+pWAEXLmGoYPS6yvsvYCuHDEN
	 ldJlDlBmyYTP+2r+4W6lrBpDUfD/9EKsW7/2GdiihQd7T+kx/sXn7FWshottqH/FUpeU/
	 gtHRzI3Bn3nWUIJTF8HuFdx8K/CG4gynXr9UB4S0MxrnNnmM5oESB0sawrWy2UGBjCtgc
	 X84OWcDWxhu7Pt7e94G0GyIpglnkoqc60sZ/64iKmyIWNQc8cdRDQ1u6V9VxVdmpjrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796755306;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SVjp7Ow1iTUMGbCfngAXgwq8xrW8dIbo7TMObxCe1n8=;
	b=hkMmYrcFWa/YSZ302Y8smZJZZp/UzFXcAUH3rmXh2qSN8Q/VxefNRMxIP0kNzjTvZ56Q
	 FXPS7epjpUDEpIiUi8pWRlPJgVXSh0rFR5233eV+DBsIUZINTnhBLr6TuLAgWP5bBngu6
	 UjHH2d2LL9KoD38gQ8ItwUnxVtXxPAIApnvofxX80oj6UJnlwzPB7a4BeAJ2Ixscac+F2
	 A5QUInpix3dw3/S6zl2aib1FQK6+47PdEfDFG+jlFqAjTf/nyjbpkOmcHOJflJIvQPoRx
	 vmgAzklKaZM0PPFvTd8jigqcFfEgaBFSiW46GkRKn7kaqrtrtFpQihBcQS1iG3rtTjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBA6E1F00A04;
	Tue,  8 Dec 2026 18:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755306;
	bh=SVjp7Ow1iTUMGbCfngAXgwq8xrW8dIbo7TMObxCe1n8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R42dh9qbGdCZOD8WU5qUkA5WbVljCkYJYlQhIDy7VG5a2uRpdqg/+85mA0pQ1s3Rn
	 O8Za/qpNC545kPETlfwcQ/OoDwE33KW5xzKF9YRfWr32ZG2N3D9HTTeOsObvldR4vx
	 nBVN+yVHzy6SSMCqLomBj9UAQl7+r7UND0z35pR762Fm5IZZ3Mxo+eXja58aT81YDr
	 ruHPrlZgIqu9EKdoJCRj2RGy0ZQPW/Qw31MllbfhDW32FnSll7cCxKtjyqog44mys9
	 sjU1rqP0g5u97w7AVqHDxlsZxUu0gg1hpG21VD7c7dpoqMaZaKqkFmnr0lgOX2z295
	 j7q1nQ+gyNqkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 668AF51485;
	Tue,  8 Dec 2026 18:41:45 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 19:41:42 +0100
Subject: [PATCH] Bluetooth: hci_sync: Reprogram the public address after
 every setup
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-upstream-bt-public-addr-v1-1-f52caa314682@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2sE0lCD+irjIY2ojNoaZRAql/
 26iy3O55+wgxJEErsMOTJ8o8Z0ajKcB/GLTgzCGxqCVNqNWF6xZCpNd0RXM1b2iRxsCo5mCmye
 vPBkFzc5Mc9x+5dv9z1Ldk3zpuf5wVggd2+SXPiXaynm1UojhOL6kSdV3mQAAAA==
X-Change-ID: 20261208-upstream-bt-public-addr-64dbf4c0ce60
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796755304; l=4164;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=sKQJH6wGppX3ABK1BWnu8DXnqTCumInQgCpdPhWUd6o=;
 b=Gt/PE04so6m2oLnDU7j32xEIHrJtqRUZgJsyLM4ALkHBMypXNLMWZLYYv4FZZrr82TT5GnXBh
 +p0j3IfcBBaDBzjm8b5Ff+fX+yNY+0TK8ocgt825Iy3w8zVvjTBeOUP
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

A public address set through mgmt (MGMT_OP_SET_PUBLIC_ADDRESS) is
programmed into the controller by hci_dev_setup_sync() only when the
transport driver marked the controller's own address as invalid
(HCI_QUIRK_INVALID_BDADDR or HCI_QUIRK_USE_BDADDR_PROPERTY).

Controllers with HCI_QUIRK_NON_PERSISTENT_SETUP run their setup again at
every power on, and the QCA WCN chips reload their firmware there. When
the firmware's default address is not one that the driver flags as
invalid, every later power cycle (rfkill, a desktop toggling Bluetooth,
suspend) silently brings back the default address, while hdev->public_addr
still holds the configured one. Bonded LE devices then reconnect to an
address that bluetoothd does not listen on: the ATT channel is never
picked up, and the link is dropped as idle every two seconds.

Also program hdev->public_addr after every setup of a controller with
non-persistent setup, so the configured address survives power cycles.

Tested on the Xiaomi 13 Ultra (SM8550, WCN7850 over UART; v7.4-rc5 with
out-of-tree board support, hci_dev_setup_sync() is unchanged in
linux-next), with the address set from userspace through mgmt: without
this change the controller is back on its firmware default address
00:00:00:00:5A:AD after a Bluetooth off/on; with it the configured
address is kept across Bluetooth off/on and suspend.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
Note for reviewers: on this board the WCN7850 firmware's default address
(00:00:00:00:5A:AD) is not the NVM's, so qca_check_bdaddr() does not set
HCI_QUIRK_USE_BDADDR_PROPERTY and the controller comes up configured with
the default address. Userspace then sets the board's address through mgmt
(btmgmt public-addr). That works until the next power cycle; this patch
makes the core reapply it after each non-persistent setup instead of
relying on a driver quirk. Happy to look at a driver-side fix instead if
that is preferred.

Test on the phone, same kernel with and without this patch, address set
at boot with "btmgmt public-addr", then read back with "btmgmt info"
after each step, btmon recording:

                           without      with
  after boot               configured   configured
  btmgmt power off/on      5A:AD        configured
  rfkill block/unblock     5A:AD        configured
  15 s s2idle suspend      5A:AD        configured

btmon shows the firmware reloaded (HCI Reset) at each power on in both
cases; with the patch each reload is followed by the QCA write address
vendor command (0xfc14), without it there is none.

I looked at covering this in mgmt-tester: hci_vhci has
HCI_QUIRK_NON_PERSISTENT_SETUP but no set_bdaddr callback, so Set Public
Address is not supported there and the path cannot be reached without
adding address programming to vhci and the emulator first. I can do that
as a follow-up if you want a test for it.
---
 net/bluetooth/hci_sync.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index c76ae0c5a2c1..26af979be4e0 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5978,7 +5978,14 @@ static int hci_dev_setup_sync(struct hci_dev *hdev)
 		    !bacmp(&hdev->public_addr, BDADDR_ANY))
 			hci_dev_get_bd_addr_from_property(hdev);
 
-		if (invalid_bdaddr && bacmp(&hdev->public_addr, BDADDR_ANY) &&
+		/* A controller with non-persistent setup (e.g. QCA WCN
+		 * chips, which reload their firmware at every power on)
+		 * forgets a public address configured through mgmt: program
+		 * it again after every setup, not only after the first one.
+		 */
+		if ((invalid_bdaddr ||
+		     hci_test_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP)) &&
+		    bacmp(&hdev->public_addr, BDADDR_ANY) &&
 		    hdev->set_bdaddr) {
 			ret = hdev->set_bdaddr(hdev, &hdev->public_addr);
 			if (!ret)

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-upstream-bt-public-addr-64dbf4c0ce60

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


