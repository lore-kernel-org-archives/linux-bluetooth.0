Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510638;
	b=CXAMqQpJnw4/NAFdAokxxfI78prQWYnaLS7eSVsadTroRylmBMlnwdclhcrvQdtaB/VE
	 UarybivbPNV0bHd0k8AMO1SnqliJXwmVOAwuwpUDaVnSc7SFOow5RKlncRDCkT0StL1Ep
	 1H2VszvsF1+TMyczcmhCxvOTy+3iljLfBVpbBOghuZRm4S+uIznrvceU56ZLI+7qGiLj6
	 B17dMJ9RxoRwRy7ceeTsHq4g4av5uIdl51zpVsvUqglhxKeluabhYM7CdGMHDFskw03qX
	 oxfHlP3tpV+2e6LRKAUIELhV0kmOenYAY3SSOtpyABrB+zoRXHQjKEWxHiFFW+20oEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1mvylkd3RPkJlSg0t6rl4f+Jo/ZcCGBxpxTgU5QDxGM=;
	b=UzDUvWe+3wRxQ2fCikmpmqVNQ45E1UEuMBMSPKTQ+It+U/o/gLVjPgRTLtiuND0+Dcon
	 XoWZ/91Exg5yvWAbtfi1yI+FIxQsk7QhV59rCJ6pEgbdmfs1m8QF9jKVlk0+otb56pW4A
	 B7HYFgNQpDq4qd3ZGhhjvKxoh9kVKqrFq1lzuboq66daG5jXuimS+gaCjjLRdK9pwG0ti
	 B/QKlRt5zymn9bl6r4NsmR6dqZvIUAHE6qHZgw4Sw7VSf6hjv5UiNnrPq73atQRFwuQb+
	 f4h8aTPCxdvwiKhEVoXpGv5upTp27D4zUTeuEzYEgo3TdtAom1jqADtCTkA0ZVaHGFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTiWQYlc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D1F606A32E;
	Thu, 17 Dec 2026 12:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTiWQYlc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11DED1F00936;
	Thu, 17 Dec 2026 12:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510638;
	bh=1mvylkd3RPkJlSg0t6rl4f+Jo/ZcCGBxpxTgU5QDxGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZTiWQYlcirCt6jq47Z6ApOhnJadV6NDFS6dTyBUxpHbwv5gdTVnoL/FlRFKUiLbQ9
	 vxvaqjJZT2ix71aBO6VBqxLEylUsmDhp+lKC/E8aadbz3locgix0GZyGeecHDodLz+
	 FZivwx+7UUSH6/N+QLdAGQTx7BjeN3mgpsTCvyYq/E/MV0vG633INDcPpBEvQch+yp
	 H4hHEhh4TGHT2i0qBPpICecMXziWFjGbbaTyS+uq34M55ulvqK3+2YnubSkzIX1AcD
	 56lmQMFzRjA0mmudCvIeUzYsEYI2jcYzU4XsLXGRtDo5wJoku00I5xkRVdKe4DthfV
	 FXcMikHavxyrQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 5/9] Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering devices
Date: Thu, 17 Dec 2026 12:27:39 +0000
Message-ID: <20261217122930.2573814-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217122930.2573814-1-lee@kernel.org>
References: <20261217122930.2573814-1-lee@kernel.org>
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

vendor_diag_write() checks HCI_QUIRK_NON_PERSISTENT_DIAG and invokes
hdev->set_diag() without checking HCI_UNREGISTER under
hci_req_sync_lock().  Once hci_unregister_dev() begins closing the
controller and tearing down transport resources, concurrent writes to
the vendor_diag debugfs file can either race into hdev->set_diag() on a
closing/unregistering device or bypass the unregistration check on
HCI_QUIRK_NON_PERSISTENT_DIAG devices.

Acquire hci_req_sync_lock() before checking HCI_QUIRK_NON_PERSISTENT_DIAG,
reject writes with -ENODEV when HCI_UNREGISTER is set, and keep the
HCI_VENDOR_DIAG flag update serialised under the same lock.

Fixes: e04480920d1e ("Bluetooth: defer cleanup of resources in hci_unregister_dev()")
Closes: https://sashiko.dev/#/bug/linux-0b2507c1-7b56-4f76-9943-ffd21ca17939
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Hold hdev->lock around the HCI_UNREGISTER check before touching
   HCI_QUIRK_NON_PERSISTENT_DIAG in vendor_diag_write()
 - Rebase onto latest linux-next

 net/bluetooth/hci_debugfs.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/net/bluetooth/hci_debugfs.c b/net/bluetooth/hci_debugfs.c
index 1af68bfc2257..5f35c5dcfe6d 100644
--- a/net/bluetooth/hci_debugfs.c
+++ b/net/bluetooth/hci_debugfs.c
@@ -1370,6 +1370,12 @@ static ssize_t vendor_diag_write(struct file *file, const char __user *user_buf,
 	if (err)
 		return err;
 
+	hci_req_sync_lock(hdev);
+	if (hci_dev_test_flag(hdev, HCI_UNREGISTER)) {
+		err = -ENODEV;
+		goto unlock;
+	}
+
 	/* When the diagnostic flags are not persistent and the transport
 	 * is not active or in user channel operation, then there is no need
 	 * for the vendor callback. Instead just store the desired value and
@@ -1380,12 +1386,9 @@ static ssize_t vendor_diag_write(struct file *file, const char __user *user_buf,
 	     hci_dev_test_flag(hdev, HCI_USER_CHANNEL)))
 		goto done;
 
-	hci_req_sync_lock(hdev);
 	err = hdev->set_diag(hdev, enable);
-	hci_req_sync_unlock(hdev);
-
 	if (err < 0)
-		return err;
+		goto unlock;
 
 done:
 	if (enable)
@@ -1393,7 +1396,10 @@ static ssize_t vendor_diag_write(struct file *file, const char __user *user_buf,
 	else
 		hci_dev_clear_flag(hdev, HCI_VENDOR_DIAG);
 
-	return count;
+unlock:
+	hci_req_sync_unlock(hdev);
+
+	return err < 0 ? err : count;
 }
 
 static const struct file_operations vendor_diag_fops = {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

