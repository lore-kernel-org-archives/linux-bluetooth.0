Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998788;
	b=vOWGMDlTY1k8vYrgasvq4yLFVlreSDxLlJUECXfi7IiMgljQkB5PhrCGEjbXnNJpeJ4b
	 i4SBkjkJj0vA7ZFD5UvWNxHfRTFrtPi+WiY8ja1PLjaMiuwpc6B4l2eQsyNtBBiGos7N2
	 V6nglqV5MGUC3tYIZDu7NYdEGMI1LJHjeYQqDOYm/wFrlIOcnzAoHCqrZZAxv4cqBuKoi
	 hR/e5/F5JwGmjoHtnsm6m8qi+lNZOtzjA31+l/DJTARruwbO68cdWK+xm2bR9hhaqQMvM
	 PgxGnvTF5suFO55TG7TVoWHMqGX3MjmJh1C/wqnr1YWkmqrh3lnokC9hxYzw7ddsidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=34tU6HrMJek3yd07dTVyy3fYYHk17RtxRCj9NQDeJFw=;
	b=00sHcXlcny5sX/PxQMAoLs9PO6ts7eIREcI1c11dthSSrdH+mLvik6gp1EjLBznD+xeV
	 vq67HuGQTe0aOMIRNzpcSDCn/14z064E0UKAApmV7CTmlRktfJrwmTb3pANWDKK7eNmSd
	 OqkUyCx//wgWlA9l08X1389i8fCnGvBdUXNKbpgJUwE/9/zpyG5c5Nn7EjKLewg8qKIxG
	 qRW7YhesvSn2x/Kpt0Wd0OavuUkkN+1QkY9O85sPS0R3Bu0V0lXVlV/b9zQh5BjOvyOpM
	 EfSCH9ycqw7xe4KOeK/ByDPUf6wWRVshaK7wqs4Pieliz0eVaclEguReEk4MlLBvRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngLj0V1R;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7596606A325
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 00:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7596606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngLj0V1R
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57728d87699so3923478b6e.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 16:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795998787; x=1796603587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=34tU6HrMJek3yd07dTVyy3fYYHk17RtxRCj9NQDeJFw=;
        b=ngLj0V1RoH847lw+7wJ35Fytgs149HlYoYP4yW30Mexwzm/g5iDwdDKFzfkpLqa18W
         yW/DAZCc6c/Fe2rUSwOn4VNnmD4jZs1xwbWvx6vYSsCPRx9Rpm836oDXCztK2xDbGssp
         WDw+P7GFGK9YS1IW8c4PQx1izjeU70tmdGyLwOBrCK6Za2lH0QYjwXX7zgFKIFKueCj+
         nvOGIeKbb9kh1MCLAAi3Yr09xNp8h2sriXnbk/ZZf+AG2tfRiPcReUgevcIMC9aKXW7j
         57P4pTYvy/vR2Ynktsj30+0zaui6Ng9zAhhNzN/3cTHvjuPXjOWw75cGJsyzEwWjJeRO
         K04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998787; x=1796603587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34tU6HrMJek3yd07dTVyy3fYYHk17RtxRCj9NQDeJFw=;
        b=j2tlWajW4xlhHZHi5nDsou1ScjJ64OeC72jnPPp9OwPnogQOqf0zeIGZjMalUYS9Fi
         Qlg/sMM+FhMOhBJVMUgboymTP8DVMebYuI3zWa7c3Zg9nN049V87PFimtDM8BC+alETp
         W7m0+hgKeiatFITXO7pjdA0QFjd3gn9oTOtGPoFlV93cZerXmWuiNkjmRy7c+XCpOuAo
         xmdJGOn/tSX5Tt0I6Ya9afaYanIrLCSr5A00V+c0NMzDOFji63RFtUt0rfPhyRUroUuO
         q2uE2lYDbOKswUKfE3NUvw5CtW5t4fzYHBz0Vp3b9wG9SoCcwDVlBUh+bWHOK2va9Wk7
         QHNQ==
X-Forwarded-Encrypted: i=1; AL+hErHJPxJoNL9SJ9HyKjIBqVp2k+ZjsaonzEvpL17ANbd3NAhERCw/5Y/ZubPyPuOuXB7Mnk+g98JWj3pDWMK/tS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IukV+tdrbBCZg4UINgOxCUTjBj2u0x+VuE9nDeSrqgMbnqhbh
	nK8ui4U17aS/Y+w2bSAl9D9cF/5LbPKi8Yixxz1gPPzHjpMExH9H3LfA
X-Gm-Gg: AZFdTZflUp+DrumTIcawrxUaGt7o0Wr9Lx6mPvhbSxqYo7o+QvZxQrE4+zlMVGI/0yT
	ZqaIgdxRW/vXGCx2ryTY9CQVkukM7iPKwJ0Iqzg0pKQVzDKo3uoj5Hnls0/WA3t6IN9CttIqQZl
	h3ngK5vHm0CSQ6gMHvZ/EWypWt/5oY524MYQYQRBr1xd135JbrnPTtfvmXn1250SwVxhdVmv5mE
	FUPl6S9X/aUuoBZ522k8P/WfHi012/98PY/pb5ezEMPmwO4OqymgvENIFVQfcj/1ug1v4cP79G0
	1SFdarrLWdW4dR/XSX1VPcHNluPObpiUlGEMMLgw3aVffSsIMF1AyDogVPOInP5cRbhmbDXTlMS
	wQRq2f//qpp4XjekBe9kHpyfssinLjke9o/SNjNjbbkR4QyH0sw2I9vDUMYlJg176HLoAgtcokf
	AJSnh/5wUbO5pQIgie3HPRkSO3lN7H/ZJiJi9P8DJYpnzdiFARtXCqRHm0IwIV5VRSGgY4HDT3U
	Qkm04t/lM4I4b1o3C6NpJuO0G+uF1M85PP6O7b8lHU1CiL57DMhuPD8HxWoo3FTP9ZBm4TrJrl9
	bKv32WgIKj6z4/boUKHfP0gfBBwAQgWAsE7VSXhA4Q5II+BWDTPyUXXpdQqvgLulndgcvw1O27O
	Eg2PbmLw07gvUb0fYZ2PI2HXlFZKiUetcKsr1OH8lsefVD4sJWegjHoh7HQeIPvl/G2M=
X-Received: by 2002:a05:6808:c3eb:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-57a0a913526mr30631410b6e.28.1795998786674;
        Sun, 29 Nov 2026 16:33:06 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a2eb50d63sm23932048b6e.0.2026.11.29.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:33:05 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Kiran K <kiran.k@intel.com>,
	Ajaykv <ajay.k.v@intel.com>,
	Tedd Ho-Jeong An <tedd.an@intel.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] Bluetooth: btintel_pcie: Clear bus master before freeing DMA buffers
Date: Mon, 30 Nov 2026 00:32:52 +0000
Message-ID: <20261130003300.1166041-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

btintel_pcie_remove() and the probe error path free the RX/TX buffers
and the DMA pool before calling pci_clear_master(). The result of
btintel_pcie_reset_bt() is ignored there, so a controller that failed
to reset can still write to the freed buffers. Clear bus master before
freeing them.

Fixes: c2b636b3f788 ("Bluetooth: btintel_pcie: Add support for PCIe transport")
Fixes: 8bb9a261e856 ("Bluetooth: btintel_pcie: Add initial YoYo debug support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write this patch and its changelog.

Compile-tested only: QEMU has no Intel Bluetooth PCIe controller, and
KASAN cannot see writes made by the device. Based on bluetooth-next,
where the probe error path frees the buffers since 8bb9a261e856.

 drivers/bluetooth/btintel_pcie.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 3b2c8bbb36e9..ceba0fbc5405 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -4972,14 +4972,14 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	if (pcie_configured)
 		btintel_pcie_probe_cleanup(data);
 
+	pci_clear_master(pdev);
+
 	if (data->pcie_alloc_init)
 		btintel_pcie_free(data);
 
 	destroy_workqueue(data->dump_workqueue);
 	destroy_workqueue(data->workqueue);
 
-	pci_clear_master(pdev);
-
 	pci_set_drvdata(pdev, NULL);
 
 	return err;
@@ -5043,10 +5043,10 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	destroy_workqueue(data->dump_workqueue);
 	destroy_workqueue(data->workqueue);
 
-	btintel_pcie_free(data);
-
 	pci_clear_master(pdev);
 
+	btintel_pcie_free(data);
+
 	pci_set_drvdata(pdev, NULL);
 }
 

base-commit: f57f78086ab54f3b3122fbaeba2c842ba7bb6d00
-- 
2.56.1

