Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658622;
	b=gdi8E9/XQi8GUFD2hQB+i8hd2EPKp7nDhHcyggCkC/x4kn3D9WgvG3CjnB66akRKP/qJ
	 tsfs0Z/8BccAeAy1gXFoRiabyFixLlSIfTFX5L5FJoO4yJxp2bNcqTV2Wvn6wv1rLHRkU
	 MGcqFJHvwARYazv75BBnAf0tK38pr5ly3SFkvj1qNBbuFCgd2Y5Zofc9fcd2UJEaf1Hf6
	 m1vR45Dv6dTziVzi0ITXB3zMxX1FPd39lXAYYTE0ZxqHB7HFtPu1vUGGl0h9ObAPKCQ6f
	 oq+D55zW1siOQk9wRbeJ1/pSA7xCLkpb2chyG5y56cz/c6CMXL7oUKmSiKRNeMcGcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JFeQxM6gkGbbNqV+xksgvQ2DSZvj0C0hN+jJWvUMwYw=;
	b=pTzUNYWGO/sDzlo62npGxXJMaOWLViLCwMnOemxcts6uahzen6SF4H/kq8XW/xGLPEIU
	 t7nv28W4/OG1x2+O9HmjITLHinhPQiTlw2ZSc9yt8LVTGaOU0ypFaGkUbrAj+yWGbASEg
	 Sje6YlUyuBv6lZvTjdcNqP3XBULEqIG2m/r7ry0R6C0QNaK4j2Z2YrF1LV4YkyRh/8ALh
	 AT5uHoUCLlHlntHKYj4q45Z+0Ojc7K3TtWwAv4vgcfkot+HIguEVlfMJxlUIZWygFh/iF
	 E+VpLR7ImZmUTMJrdRI05dtBXG0mYzA71Ih/rd/XDwhM+qpP3Y7s6GW0zDJPMM8dlXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HzRpE8b/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A04606A31D;
	Mon,  7 Dec 2026 15:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzRpE8b/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA66F1F00936;
	Mon,  7 Dec 2026 15:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658622;
	bh=JFeQxM6gkGbbNqV+xksgvQ2DSZvj0C0hN+jJWvUMwYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HzRpE8b/PCKDFQRyPKRzFMZEPJVCKnBQqFI1wvIxjb0nepaGM3HlQU/aDaAmzsShD
	 OJgYyaelewHxEYp2NlgJirrRJSJr4vQyxHxTrYqd/z6raZ6qKWJVzi9BtTmt0uub/u
	 BkRhz1n/TdBEYwW4797yUkrbH1DNlay+Shau6nJm9vcEhtenlAfKzRXjqwykoXZ4R7
	 mmXerAMst0GB+7kz6EC5j4n0EiYlT9gT2KvvxzKWI4Fe9muQyf/+IpoDm6kCUjzo4w
	 nlE6aI6XHm3bY82sSm5mxS+eal4Ci3a8N+qqC9yz5IA9k2qG5KcuzVHlvZqvJiCrgV
	 aK81Wpm8nuK7g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] Bluetooth: hci_qca: Cancel memdump work items in qca_close()
Date: Mon,  7 Dec 2026 15:48:31 +0000
Message-ID: <20261207154915.2417-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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

qca->ctrl_memdump_timeout is a delayed_work queued on qca->workqueue
whose pending timer (MEMDUMP_TIMEOUT) is not cancelled by
destroy_workqueue(qca->workqueue).  If the timer fires after qca_close()
destroys the workqueue and frees qca, it attempts to queue work onto a
freed workqueue and triggers a use-after-free.

Cancel ctrl_memdump_evt first (so qca_controller_memdump() cannot re-arm
the timeout) and then cancel_delayed_work_sync(&qca->ctrl_memdump_timeout)
before destroying qca->workqueue and freeing qca.

Fixes: 7c2c3e63e1e9 ("Bluetooth: hci_qca: Bug fixes while collecting controller memory dump")
Closes: https://sashiko.dev/#/bug/linux-b888e444-3309-4faa-8310-4c2228c7ee3b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/bluetooth/hci_qca.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index d51db761f5a6..511cb8200eb8 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -735,6 +735,8 @@ static int qca_close(struct hci_uart *hu)
 	 */
 	timer_shutdown_sync(&qca->tx_idle_timer);
 	timer_shutdown_sync(&qca->wake_retrans_timer);
+	cancel_work_sync(&qca->ctrl_memdump_evt);
+	cancel_delayed_work_sync(&qca->ctrl_memdump_timeout);
 	destroy_workqueue(qca->workqueue);
 	qca->hu = NULL;
 
-- 
2.56.1.915.g69d5ec7298-goog

