Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863956;
	b=fZ47xfBPSD50SrbZnzcVo6ME/NrGtNc5zHcPYCZHmkBn8P+vTB0mb/T0CoT4LS56JfKV
	 fZk9fNqCNNR4UiGOrLyNIgjM4pGxFPmV8v5bHKYiZA4n0xq62vJorDCsVYrheiT7nb26S
	 5k7g8npoVrBnuCTziYJe+VmOvZNKpzMGInkLHxtwyxCuJOs26Gj0A7l1IOmm9Z+u5JR/Q
	 OHBOjmrcFd+is5MNKFqFlwAH/ODqKeWnb4JGQm07UQvCXakVPl85zYms+AzT2JAqyOqtA
	 etzFgIfv+2T1IavOsYxVy7EQMVwMauwbTiwinie4r7flOAID9YSuOPv1kiZHTmqX/xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=AAIrx+d2uglAH0qw6nCHvxDxxPr5ehio0JsyjAFp/pY=;
	b=2WCjiUfCNNvv/N5Hxu56SZ2CLDeryIhu1Oil7nbZbiAeRRoi/9qpGv51TNbgAMM7WZRZ
	 AChPIFB0KZrJWD+fJnKgrAjRO0n1qGNl9ojRvmWFibidZPNq5JG7xpmJtxMc/h1cs2HRO
	 Xa1u9o2llZD52+3sp274raeiKIE7t/A98STWsKSx6JYf2q1+srnepm1ziRJl54UKOejLP
	 Y+iC9FKaNfUBSOFd6FJyjIk8NPZ4tMq8hGY+r0+iiU3/vACE59+hi7mYoA20uJbztIXvq
	 1HqC5aas9EmgJU73YdR7nA+wfUOnK2A8bwRlIM89QSfhvUWfRfN2xU9azc6jfbU3l6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=podgorny.cz;
	spf=pass smtp.mailfrom=podgorny.cz;
	dkim=pass header.d=podgorny.cz header.i=@podgorny.cz header.a=rsa-sha256 header.s=szn1 header.b=Sg6zotti;
	arc=none smtp.remote-ip=77.75.78.89
Received: from mxb.seznam.cz (mxb.seznam.cz [77.75.78.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88438606A31A;
	Thu, 10 Dec 2026 00:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88438606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=podgorny.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=podgorny.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=podgorny.cz header.i=@podgorny.cz header.a=rsa-sha256 header.s=szn1 header.b=Sg6zotti
Received: from email.seznam.cz
	by smtpc-mxb-5cfd576d54-hzgnw
	(smtpc-mxb-5cfd576d54-hzgnw [2a02:598:64:8a00::1000:909])
	id 58e9d9c8eed374d15d66c380;
	Thu, 10 Dec 2026 01:52:14 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=podgorny.cz; s=szn1;
	t=1796863934; bh=AAIrx+d2uglAH0qw6nCHvxDxxPr5ehio0JsyjAFp/pY=;
	h=From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc;
	b=Sg6zottikKMA6Yb9qDrsqRXBvKdKgqsoQ1Puly5IGY+1Hd+gpC1aS7AyWszjPII3c
	 n4dF6IYL0l1tjbUiZ7LDEwTbkjWNUMZAR2hwRF4oaekLI6FQ5FEeXzn+js5Mmn6rkm
	 CYIheYIIoGi2pXkvWvsXbPjjMIhSrwtTyA9Ex7J7UqO9U76KNfQZQAsaR2PM82EdPR
	 +IO7CIjrI1GjbpO4o7UM/iOu1auBPMjNkkSPvOhZN+aGpyOvN9eQXfA3db+3vbDnfs
	 cuRMOv+Kgo6L9AMNafYnF1Fad/VPFwl9nf5BvcBD16RLU23JIzRZYfB2bw0qeY5Wnu
	 n3dmrYpuWu0Vg==
Received: from [192.168.31.71] ([2a01:9422:904:1ee:e65e:37ff:feee:e29c])
	by smtpd-relay-7ff86578d5-j5k2g (szn-email-smtpd/2.1.7) with ESMTPA
	id d8cf331b-c867-47cf-b958-cc8c75a61ff0;
	Thu, 10 Dec 2026 01:52:13 +0100
From: Radek Podgorny <radek@podgorny.cz>
Date: Thu, 10 Dec 2026 01:52:12 +0100
Subject: [PATCH v6] Bluetooth: find an RPA peer's connection parameters by
 its identity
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-upstream-le-conn-params-rpa-v6-1-8f5ddff2ee8d@podgorny.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43QTU7DMBAF4KtUXjPF4580YcU9EItxPG4DxInsN
 GqpenecsgnqoizHmvf5aS4ic+o4i5fNRSSeu9wNsQzV00a0B4p7hs6XWSipKkSJEIYExzFPiam
 HL4Z2iBFGStRnSCNBUFqb4Kz3tBNFGROH7nT74e39d85H98HttLDLhqPM4BLF9rA8uQkin6bnn
 vLEaVk4dHka0vnWccYF+n+dGQGhqetKNSQb1zav4+D3Q4rnbfstlkKzWosGlURdbxEru0Nbwok
 8f96n9DrVPO6hC0UelbLOSVeHe9GsRGUeiwZkubb3lp3BYOy9aNdi9Vi0RXS7INGStlLpv+L1e
 v0BAxC5QS8CAAA=
X-Change-ID: 20261101-for-upstream-le-conn-params-rpa-f2334fb5dda7
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 Johan Hedberg <johan.hedberg@intel.com>, 
 Jakub Pawlowski <jpawlowski@google.com>, linux-bluetooth@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Radek Podgorny <radek@podgorny.cz>
X-Mailer: b4 0.15.2

hci_le_create_conn_sync() looks up the peer's connection parameters by
conn->dst. Those parameters are stored under the identity address, but
hci_connect_le() puts the peer's cached RPA in conn->dst, and
__hci_conn_add() no longer converts it back when the controller cannot
translate an identity address.

The lookup then misses, and the connection is created with the
controller-wide defaults in hdev instead of the peer's interval, latency
and supervision timeout.

Resolve an RPA to its identity before the lookup, as
hci_connect_le_scan_cleanup() does. SMP can free the IRK without
hdev->lock, so the identity is copied out under rcu_read_lock().

This is the only connection parameter lookup that can see an unresolved
conn->dst. The others run on a connection that le_conn_complete_evt()
has already moved to the identity, or in hci_connect_le_scan_cleanup(),
which resolves by itself. Resolving inside hci_conn_params_lookup()
instead would also change what Get and Set Device Flags, Load
Connection Parameters and an explicit connect do when userspace gives
them an RPA, which is a separate change from this regression.

Fixes: 4914c4998961 ("Bluetooth: put the peer's on-air address on air when we cannot resolve")
Signed-off-by: Radek Podgorny <radek@podgorny.cz>
---
This goes back to v1: only hci_le_create_conn_sync() resolves the RPA,
now copying the identity out of the IRK under rcu_read_lock(). v2 to v5
moved the resolution into the shared lookups, and the series grew far
beyond this bug; why I dropped that is in my reply to v5:
https://lore.kernel.org/all/20261126-for-upstream-le-conn-params-rpa-v5-0-b7f015a35023@podgorny.cz/

Tested on v7.3.8 on a Raspberry Pi CYW43455 central and a peer on a
resolvable private address whose parameters are loaded under its
identity, three forced reconnects with and without the patch. With it,
every LE Create Connection to the peer's RPA, also after the RPA
rotated, asked for the stored 7.5 ms interval and 10 s supervision
timeout, and the links came up with them. Without it, the same peer
got 30-50 ms and 420 ms. A peer on a public address got its stored
parameters either way.

Per Documentation/process/generated-content.rst: the patch and this
message were done with the Claude coding assistant (claude-opus-5-5).
The prompts asked it to fix the RCU issue Sashiko raised on v2 in the
v1 fix, test it on the hardware above, and review the result with a
local run of Sashiko and with Sashiko's review prompts run on the GLM
model through the oh-my-pi agent. The author directed the work and
reviewed the result.
---
Changes in v6:
- Back to v1's fix in hci_le_create_conn_sync() alone, with the identity
  copied out of the IRK under rcu_read_lock() (Sashiko on v2). The
  resolution inside the shared lookups from v2 to v5 is dropped
- Rebased on bluetooth-next
- Link to v5: https://patch.msgid.link/20261126-for-upstream-le-conn-params-rpa-v5-0-b7f015a35023@podgorny.cz
---
 net/bluetooth/hci_sync.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..0dfa4066f979 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -7604,6 +7604,9 @@ static int hci_le_create_conn_sync(struct hci_dev *hdev, void *data)
 {
 	struct hci_cp_le_create_conn cp;
 	struct hci_conn_params *params;
+	struct smp_irk *irk;
+	bdaddr_t addr;
+	u8 addr_type;
 	u8 own_addr_type;
 	int err;
 	struct hci_conn *conn = data;
@@ -7646,7 +7649,22 @@ static int hci_le_create_conn_sync(struct hci_dev *hdev, void *data)
 
 	hci_dev_lock(hdev);
 
-	params = hci_conn_params_lookup(hdev, &conn->dst, conn->dst_type);
+	/* conn->dst may hold the peer's RPA, but connection parameters are
+	 * stored under its identity address. SMP can free the IRK without
+	 * hdev->lock, so copy the identity out under RCU.
+	 */
+	bacpy(&addr, &conn->dst);
+	addr_type = conn->dst_type;
+
+	rcu_read_lock();
+	irk = hci_get_irk(hdev, &conn->dst, conn->dst_type);
+	if (irk) {
+		bacpy(&addr, &irk->bdaddr);
+		addr_type = irk->addr_type;
+	}
+	rcu_read_unlock();
+
+	params = hci_conn_params_lookup(hdev, &addr, addr_type);
 	if (params) {
 		conn->le_conn_min_interval = params->conn_min_interval;
 		conn->le_conn_max_interval = params->conn_max_interval;

---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261101-for-upstream-le-conn-params-rpa-f2334fb5dda7

-- 
Radek Podgorny <radek@podgorny.cz>

