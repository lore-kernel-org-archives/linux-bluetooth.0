Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475236;
	b=nwhFwQ3dsTIKNESrOgws2dgcm6vP1I5oKH/cnkszaGtlDhZdDIFbVMC+elVIOkADqNTb
	 Gns6zC3Yc3bs7isI+PYRXNbp0le72jLuPc6iRHQoaCniYUvtaUAvVlVJhZnTlE/dscLsm
	 up6EEt/bn+UKRJCtcI1PiqDH7T3MCQq5qdUtihJNv7bkIVpLa5hQpkvX6iUBDfbkDofLa
	 vV7jecafQ5RgTh8HHTRxR2yGM3h0xxxNSqCj7tCIXFWjfYR4AQ6SvPo1cWPDaaAt+Gvoy
	 pfr82u+FqRwPziMSpQwBgjf5KVHZShLXcc+YjXYEErp/hnhZVYZ9XBI5yBMMh0RNmhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475236;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ov9E1PXTzG0VyReTSqquuNQ0PfzgQjY1nvTCgSuX3dk=;
	b=u6qDeY43x9pSwbFLf4nmCQX9xcTKInH70MqtpRX4qvsInUGBghJXEnvQnKEszQ5MOMNW
	 V9+9FxUebvJgcbhhx3Qm5AS8Ukv7TEmXhQb2VcqA0ZBh8lI0E0aY5/PB7gzOj6sKyIHja
	 9SSGsj+t+QM1RPCM2IkSpM8YOIF6CswXAPkv2jG2+etO8NMFJ91TXKesvAMpMhg+9hsAz
	 /Rte8dWEa40Et4M7PEUXfA3H7PlXHr3tdAJVIDIuXNWamUlMFqW5EVGZyFOxo3ijawfix
	 57q5e873dY+hnoVQEjm5eA9lBQYRadq0+YD+GmAPmOisB9+uystbR75fNcCf80dEN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VITl7dmq;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EE0606A31F;
	Mon, 28 Dec 2026 16:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VITl7dmq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ov
	9E1PXTzG0VyReTSqquuNQ0PfzgQjY1nvTCgSuX3dk=; b=VITl7dmqALRplPHXyj
	9XkVgbykMvCI4vAH/I3UYTEc4k60rZQB6o7IzhlL+/414AvfNbSiEweZh38N9ZQY
	pFIF/Ug0r+tf+CN8AxVg3oFT/h8t6lwviZJFk7yeZJuAQWrrE+ov3IV6T3KI2UYY
	NdOrNBNVwb118tO5fODzAZ0DY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3p17RjTJrhPueRg--.46268S2;
	Tue, 29 Dec 2026 00:26:58 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: brgl@kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	jjohnson@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] wifi: ath11k: don't free HAL SRNG memory when crash recovery
Date: Tue, 29 Dec 2026 00:26:57 +0800
Message-ID: <20261228162657.6682-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-10-wireless-cover-20261228@163.com>
References: <river-v2-10-wireless-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3p17RjTJrhPueRg--.46268S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrWxAw17AFW5Jr4kuF1xXwb_yoW8GF4DpF
	Z7uay2kFy8G3Z7JrWftr4xAa4Yqa1ftF9xGr4Yy3s5Cr1FyFn5tFyYqF90vrZ8KFWDJFy3
	XF4YyF13CFyDJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joJP_UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BL+A2syjdIAuwAA3+

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/net/wireless/ath/ath11k/core.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae2730..b859b26f3 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2349,16 +2349,24 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 
 	ret = ath11k_core_qmi_firmware_ready(ab);
-	if (ret)
-		goto err_hal_srng_deinit;
+	if (ret) {
+		/* The firmware has been stopped and the data path is gone,
+		 * but mac80211 may still call into the driver (e.g. drv_start
+		 * from the wiphy resume). Treat the device as crashed so that
+		 * WMI, CE and DP TX bail out until a later recovery succeeds.
+		 *
+		 * Do not free the HAL SRNG memory here: it is allocated at
+		 * probe and freed at remove, and rings that were already set
+		 * up again (e.g. by ath11k_ce_init_pipes()) still point into
+		 * it.
+		 */
+		set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
+		return ret;
+	}
 
 	clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 
 	return 0;
-
-err_hal_srng_deinit:
-	ath11k_hal_srng_deinit(ab);
-	return ret;
 }
 
 void ath11k_core_halt(struct ath11k *ar)
-- 
2.43.0

