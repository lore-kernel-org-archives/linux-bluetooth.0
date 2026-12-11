Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000988;
	b=TGgDAiRN7YRAr9ZKB4flPnXTFSAoZngHc10Xhsn8jURMfu6+bfeXsTYliiuljUjhAwnI
	 Vlz6TvNcgMuI0vSJtSJwmgrgX52YDut/F+TJi46qwVieNU7Equ0FHjHHbeOLhj2wg/ltS
	 DlFc38inE0Mu+s+x2HhAHV9HA0QIThQgyc0bdKmKa7Ly20JVhAj5msO/Dl9YjJVYMtueC
	 8nntEUv/cYvjOzAH+g9pwOxGcwCTUjMxoo2eMJIJKQoUUJwXfDmUmJih560hf+f9uuOXq
	 XfRkw3mJJb3uCbgdAbmRKm/HIJm72b1MYyBjQ91JrahFbqH1eOnwI7K2PJQ9sL2kL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IhbRTg28xarwcrO8Pju+BKuX6Ihts3UGpQtZSuMAsHk=;
	b=FVBPYBEEfE09WzSvYeEw5Sw9IxTSMP18OoPfFEdLENlgrrpwnGgtBWvEqWWi6n5Ep1vc
	 W5ryOnEgnTK7SHRmMcvhzHqdpo1AblauZ2JptrCiAEEMZDlgoo2yGwtnCaPaGuafbDWos
	 X8cuR4JbhTU4zs2YtheeUKzw1T3HTjby1XCEDyLwyfT62xBAVN/+PXaC1EY+jwGUPpNoo
	 JYKErGYW8QHihU2E0FCkRB2yRfNrw6cH2cQaMuIHecXZF/TLWt8xCf9s8GfDdvlH8F9/g
	 BUpOPvbcIetocE8ouub4aWRYWfGGnAXnSR6mXR2Wph0Y5VNN7NHCQ4kY6RTV9qyX1zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjGu4hS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8A2606A331;
	Fri, 11 Dec 2026 14:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjGu4hS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233551F01562;
	Fri, 11 Dec 2026 14:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000988;
	bh=IhbRTg28xarwcrO8Pju+BKuX6Ihts3UGpQtZSuMAsHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IjGu4hS4FSiglixWIp96t+FyXg7HBDEJRmGGsDPXndTGDsLhRSeeXMvlf8xn4y+cV
	 pIuQFhwrbIjPOPi5a/COLyvijFL+6Oe1E1OEGglDdh5+wi6vmklF5BpleS0tVbeeW4
	 bhAn7MWY+0pcVgHLuYJmjo6Vn2OpaqIKcgsStCjQuAbhlouggK8kUrhArxxpySktwM
	 ino+gN5TBfyzEh3zzbKxEjj6LczAFKS4A+R1S08INb8xyIhaCnUuN6+oumSTmpwOFd
	 9JJU5dj7eqSDTdfuyZJs8RpP+8qBxfEHSE3+uQu1IMIIQfJ6m5wdhetdwV4CYh56B/
	 q91NgBvdlXsng==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/9] Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering devices
Date: Fri, 11 Dec 2026 14:54:05 +0000
Message-ID: <20261211145535.4008466-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211145535.4008466-1-lee@kernel.org>
References: <20261211145535.4008466-1-lee@kernel.org>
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

vendor_diag_write() invokes hdev->set_diag() under hci_req_sync_lock()
without checking HCI_UNREGISTER.  If the underlying transport (such as
btusb) is concurrently disconnecting and tearing down its diagnostic
interface after setting HCI_UNREGISTER, set_diag() can access torn-down
driver state.

Check HCI_UNREGISTER under hci_req_sync_lock() and return -ENODEV if
set.

Fixes: e04480920d1e ("Bluetooth: defer cleanup of resources in hci_unregister_dev()")
Closes: https://sashiko.dev/#/bug/linux-0b2507c1-7b56-4f76-9943-ffd21ca17939
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/hci_debugfs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_debugfs.c b/net/bluetooth/hci_debugfs.c
index 1af68bfc2257..e573b4b149c5 100644
--- a/net/bluetooth/hci_debugfs.c
+++ b/net/bluetooth/hci_debugfs.c
@@ -1381,7 +1381,10 @@ static ssize_t vendor_diag_write(struct file *file, const char __user *user_buf,
 		goto done;
 
 	hci_req_sync_lock(hdev);
-	err = hdev->set_diag(hdev, enable);
+	if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+		err = -ENODEV;
+	else
+		err = hdev->set_diag(hdev, enable);
 	hci_req_sync_unlock(hdev);
 
 	if (err < 0)
-- 
2.56.1.987.g2ec0ab4260-goog

