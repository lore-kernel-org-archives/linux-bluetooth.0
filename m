Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731064;
	b=ZH19qxr/7UyVcAZwmE2Gvd8ljbJpzDAdCIr9gsD4RKxYFQQT2yubZV+kEUkpufdmh7Mf
	 7+sqKiQMUTmHVMRlQAgyXW+ZyI82IbzglifjM61i2Xxi6Yu2y6ZhEIGRwjP4pkBXr+KjM
	 GUiglzZGnHUeZN/qTLgFqz+7YK0YyJJM6aeHUgyiU3P8AY0JyjEGO9h8IFElml3Qyxa4Z
	 ccI0xZE9sDVJiHulnVIta6WYkqkbZCDCg4bwkO2J/EbPcbPmD4HDo/Sh6ENUQlXY9ZFnv
	 cV2P9NEJ9Xc+KnySaowpAEScjJJ2b+k5Qi59QNPx8D2IptfNY0aTqsavFnMvSYo6IGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tpIW2fsIQrJYrdmf1/ykZeI3OV0Qq69h00XIylVh2VY=;
	b=g/8O75/o6SXagBA5dnAHrMCf2WboF4a3+FdKc1AOkET5Odx9R0mY99BaN1SW9WFY7shN
	 fks+svJqQXNtv5U/NAMjIjp9pYsXQy9oAsG22ZfcuJYXGz7g/B2NKcgxBNBhGc/xoWL6Z
	 cu3Epov/6nUenSDy8uBRHKwi3wkrnIedDJm6hGON+lgCKpjW2QxkiMEXtjSjQqdYXoEv/
	 U1vpMUOnNUjaf+8g4I/EDSFsWTheMwMSCm5b04Xw6X/zx8dMl9qXqst52R7S1yDgX8P36
	 vDuxLIv3ZOIjcZN/EoiaxS35xfnYgsd8pO6rSnqR5PlFhGYBot1bRTwSUdIk9JAoGgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjtDtFSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E874606A31D;
	Tue,  8 Dec 2026 11:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjtDtFSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C16B1F00936;
	Tue,  8 Dec 2026 11:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731063;
	bh=tpIW2fsIQrJYrdmf1/ykZeI3OV0Qq69h00XIylVh2VY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DjtDtFSMBnqOJi1gy7tz2a7Ok0pD5aKe7+yiLlB3VmmqAJD7qqDtuh9UjLYzjjF49
	 hgPKi/v3SgMlGnS5SggvtfH8gK+09j5W7w87EEOipVX0/fg3egU4sr0mDIcvM+KwZ4
	 HuVSukWoodY3o7vi0veniqcyL/Jr5W4s+0izau2mu9VdZuYEKrGdND0QY9SG4kkZib
	 5OlHXS083lerz2S5vqeHTLU8thjmGbsWQpZisxWI2IJ/E3h3ptUV/MI236gvnc8Ngj
	 kB+jGRiYqNG6oaspJ3v9tsnL3ZUOsBvKJ86N/iQAoqykkPsbYrEKpdU3blYHzHV8St
	 Ru85s3AxBRL4w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 8/8] Bluetooth: hci_qca: Cancel memdump work items in qca_close()
Date: Tue,  8 Dec 2026 11:55:59 +0000
Message-ID: <20261208115641.3436920-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
References: <20261208115641.3436920-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/bluetooth/hci_qca.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 08a3498e712c..492db07b967b 100644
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
2.56.1.987.g2ec0ab4260-goog

