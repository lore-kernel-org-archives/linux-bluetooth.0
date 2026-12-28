Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475265;
	b=h0UznVECRTI1XmrsHrU9qRDBOP8NZDVkWO1GrITxzWIoCu9c29G17+BN5nxSFjs3uYxy
	 dx2OBP1l9fsaWDJFXFr/FThFzAtstZqV4L7AV/VNyFleKsWBS/P8hStYRW2kAuRFJ9Y7N
	 taC0BY13pKWeLOlQK8ZFl+19N2/PEDI4sK+fWO/uV2MHBBN8rz/Rgf8s/n80Q+cT1TLB1
	 bBgdpKY+aFtBpwyEgh3m3sn4aeLR4arq5xdz+tcpJXCDSNPoyhrzP4Zp4F+gfTbHT+gWm
	 pmheEiaXZw9Xox+hZxkkRWkhH8OYjb5Q6Pd7q0Q61aGD4xeC2RWaILYmQRSuSn/ZGjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475265;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=DQHcHP5Q6/rfB3BKHDIF5WM8c8InOKUV58TWpp0rSOo=;
	b=LTdBu+YNdazlnfJVe7B2XK7/JebBC6S/ZrJCcCAbjo9wCjoOgRsU6A7sYToiHAiaMPoE
	 YseVB1mDK6v15S3KG6Lsrn/VIlQcyCKBAaI+P6bTKtru+Gy4H70iNZa3OPr8u0aZyx4YL
	 nrq6HeS0PU4W3joz2x3dzEoztJmMlMGVwpfoMDsGoAEwgzhCUwQz9ntHtLMSMQ4w8oFcE
	 sM+s4y8IqBzJA5B7kFYjMYckqK0FobyTRUSoL8GCr7mbn8lUHXBbqK0rodVea9lvPkYnS
	 hA1XfUXdpindGyAULVAtMKeEEb/7y1sXB0lW93a+gESroFdrh+sszJ39PtIaXew0yFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XueZpGpx;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A049606A31F;
	Mon, 28 Dec 2026 16:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A049606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XueZpGpx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DQ
	HcHP5Q6/rfB3BKHDIF5WM8c8InOKUV58TWpp0rSOo=; b=XueZpGpxi595rhnfdk
	nKvVK3tVVq62hhAEOmFVUDdZliLfKZib2Swf+nLWiBHLifnZpjNlknf4MhzRFBpW
	tDTH6HPEmpgiOqchiL4BKNMdqN1UUqiBL2AEUEpxDoigHEWJMSE2r9tMEfdpVcLE
	jsXM3rfpD22riS0Om60vgSg8g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnb17wjTJrgg+fRg--.28227S2;
	Tue, 29 Dec 2026 00:27:29 +0800 (CST)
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
Subject: [PATCH v2 2/3] wifi: ath11k: use kvmalloc() for the TX completion status
Date: Tue, 29 Dec 2026 00:27:28 +0800
Message-ID: <20261228162728.6696-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wDnb17wjTJrgg+fRg--.28227S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFy8WF15WrW8Cr1rJry7ZFb_yoW8XF48pF
	Wjgw4qvayrZF4xXFsxJFs3CF1Yqa1fta97urZxKay29r1UtFs3t3Z8tFy7XFn8C3yUJF1U
	ZF4Syrn8u3Wjqr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWc_-UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xEHC2syjfF3YgAA3G

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/net/wireless/ath/ath11k/dp.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index be65d73b9..45602ec2d 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -1040,7 +1040,7 @@ void ath11k_dp_free(struct ath11k_base *ab)
 			     ath11k_dp_tx_pending_cleanup, ab);
 		idr_destroy(&dp->tx_ring[i].txbuf_idr);
 		spin_unlock_bh(&dp->tx_ring[i].tx_idr_lock);
-		kfree(dp->tx_ring[i].tx_status);
+		kvfree(dp->tx_ring[i].tx_status);
 		dp->tx_ring[i].tx_status = NULL;
 	}
 
@@ -1093,10 +1093,10 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 
 		dp->tx_ring[i].tx_status_head = 0;
 		dp->tx_ring[i].tx_status_tail = DP_TX_COMP_RING_SIZE - 1;
-		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
+		dp->tx_ring[i].tx_status = kvmalloc(size, GFP_KERNEL);
 		if (!dp->tx_ring[i].tx_status) {
 			ret = -ENOMEM;
-			goto fail_cmn_srng_cleanup;
+			goto fail_tx_status;
 		}
 	}
 
@@ -1107,7 +1107,14 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 
 	return 0;
 
-fail_cmn_srng_cleanup:
+fail_tx_status:
+	while (i >= 0) {
+		idr_destroy(&dp->tx_ring[i].txbuf_idr);
+		kvfree(dp->tx_ring[i].tx_status);
+		dp->tx_ring[i].tx_status = NULL;
+		i--;
+	}
+
 	ath11k_dp_srng_common_cleanup(ab);
 
 fail_link_desc_cleanup:
-- 
2.43.0

