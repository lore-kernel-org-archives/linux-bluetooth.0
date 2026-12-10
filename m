Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921444;
	b=aETKFqc0+NKh/XsuAiTwIcgv4ECA70rcheyPvye4vi2X4X3zXFaVwZq5nkHfmndbEyLP
	 h0qdZx68KLxo6gipcVlbZ0qJzxLBL8rZkmkWHQn0mdTKpHy/PXXUQtzYUc0Ykxy5o6eqM
	 TYluZClQFgEUzcIExs1tVEhzn4AV9ADQDKMVTj/1YOxOG3Yi1clbQDKRpqB93eirJ3LVK
	 e2ZPlp9L3+H/baD5bijJwaPpeDGVLueyRiZHhVU6YogFZmoN0nqSr/LALWCdi0QUUQimU
	 MsmYVp8m/S9QZr1fQ27413ECD8uePCDNAyq0z1bQHqKjoKkrsQetVDbNUurvN1UFukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHTWqLy0B2IMDr2eII83sDPhjF5ZhmXRBFzMAZzwdyo=;
	b=0zAebaX3yva1z61Z1F6OA/diDlQ70Gkdg9BnQKqjSZq7MnsFBMAT2ppc+x5YdjaGfqPF
	 vvCRLxiI1SRutkNjIPV2IyO6cGBe+VlfohajPkAIasWrOJpC70qWH3RuxBgNxm8s3INoC
	 TLI4KoDpizL/FDCjUaoHLsN655j1VYTKeYdDQsG9MQrgvdEZAaJkFYAckA+vR2SswCVdB
	 WlJaehNsVrU0haAfdqRWYqia1AL0q8YjHk7aUGwPGkWu1/7Nx3EIf00nyg2hf44klvHMp
	 D5bvHYhv8OCRoiMJlRKI0g++AUd9AVypP1KifM/z2vly7NEJC0ABPMk+8yntejfhClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lvM/UFF0";
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCD7606A338
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCD7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvM/UFF0
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db2037c561so52069137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921443; x=1797526243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HHTWqLy0B2IMDr2eII83sDPhjF5ZhmXRBFzMAZzwdyo=;
        b=lvM/UFF0kFLhF/lbdVBftKwbUG9d/9nOIt68qcc+7cOCyxPi6QDlObKcG9ikEh89lL
         Y1yfSP8UqDeqdKYftH0DJqThAvniPnY1+BNSUEkbzvvN1ZIn+7GELMpmgxQ2xRXtBzmQ
         0XdlfcaCjN2Rc0tWrCZYf63wRqGKV9BQcBppcCrKMLySXLJzKRQaRSEgpPH8Z6H7L0Rg
         WrRAu1UmWSXdjhcX4cyise3zmSNKByrc0GBBn6HJE1M33gGncJtJBG2XiyB759H1iqDx
         9oK6cxUMrDEKLPYFCU7qW+4SUeAvBV4yxhb//42bpn0/EzPK4OztbJ44GQi5fMW7W4qh
         L5uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921443; x=1797526243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HHTWqLy0B2IMDr2eII83sDPhjF5ZhmXRBFzMAZzwdyo=;
        b=AAhIw2A4wt/zRwVBzCSrYPUUBm18JYgFSO4CYiwvse0WXYHeZqq+Gjzi5tKRqcwGeB
         eFgAYqwY2il2nYyN20YDG+++/edFJqZyKy6pLbR263FebqJeTz+UrSpH2Q63wZqEEm2Z
         Zq6jJPtiVm1x4oVzSRgt2ZogbO6v1pM8sNpxLD8Ln1INEz1Wgwq4OcacDb8KQVD6lUEp
         7PVHGxYel+wFjsVIVCj7xEaP6zjDGr5dp4O+JbMXa+WZsDLGWeFOJRxK4p0xUcMGBjKk
         13OcJzO5LZgJSZJrAhDCabOMYeCkjnG0ckOMJoRIlh1GCjm4X2fSqa/xe0dCUJb3r2yO
         wwSQ==
X-Gm-Message-State: AB4q+uFaZ3Msp/FsxylViEtHe6K7irrtwc2nMjhzjOyw7/63IJW7HimD
	2JtshwhXtdBs9w7MdMwnXbyQtrhkjHRq6HYb1ujQV1SsOo2BUj958qMfeHIEZgDf
X-Gm-Gg: AZFdTZdJbqPgnYLxzB4uGPCTyKVVYxGngfbtZhbK4SsFbpjo3YbloW9jpNZvrsJ9gb5
	d+C84sdt+u/zcCdg+JWBlOLo9O9R7OttAhUD/psBvRnEh/1/cuFmfVxY1NoBA2fvx4sxYaVIV/7
	oTeaa7SGfzeofoKkrLYD9Rfeql/TIX2vV/Dy00BsA7fzqlF7B6aYatJhkk0EwYN6iOgEJBk7JgM
	/o1qb0VeZCBuYuKpaK8gogDOskeEE07/bhxHdObl20DMQfZU4DwhH1UcQWIXlCZhRt9exWfp5Bz
	kCSodr0cdi2Hay5kcXrxlnTJEJD7q0dTrEvi54g/kbnCvm7NrphlzYY/tEGA2TTOBpnPRwKIdLh
	lCsarHUnpkXnlxlssjUxZ6Ru8ty4IcqneVwekwF2bDVrzEELDDxqu8/VmzMWBPL2zgIptPREmrq
	yQGnoL+uvkqVcTlmnSMjNFZ12o6DU3tUc1h01A7df467yF+jZzuDh9scM3IJwTFou1t521Gm9zk
	9axbko7XtFsCM5t+hQxjbmrxvuQXAZVBEC7jKZ7o5PZ9mNRVm5mmx+95RMQXzCjTfgvHY0CWtFn
	eGbQ+6R26mjHiiBzncMgC/Y28W746P/xeDazsvObZU9BHkRdT1sCXmlROdgfuZlUi+UCBnIvlGS
	xBAR3WW9/rySRHMrYliP88UD+lGdlOtdY573ZXrnRgRwqSb7hl20tklk=
X-Received: by 2002:a05:6102:3c91:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7db48ed264bmr4234428137.7.1796921443081;
        Thu, 10 Dec 2026 08:50:43 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.42
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:42 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 33/39] doc/functional-bap: Document broadcast restart test case
Date: Thu, 10 Dec 2026 11:49:57 -0500
Message-ID: <20261210165003.3579200-34-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe a broadcast sink synchronizing again once bluetoothd of the
source is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 9d522bc7bc56..211979c520c9 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -682,6 +682,35 @@ test_bap_broadcast_ac13_transport_acquire
 	Unlike the true wireless pair below, where each sink syncs to the
 	BIS of its own channel, a single sink syncs to both BIS of the BIG.
 
+test_bap_broadcast_restart
+--------------------------
+
+:Setup: As above, with ``client/scripts/broadcast-source.bt``.
+
+:Steps:
+	1. Sink: ``transport.select <transport>``, answering the broadcast
+	   code, as in test_bap_broadcast_transport_acquire.
+	2. Restart `bluetoothd` on the source, as ``systemctl restart
+	   bluetooth`` would: stop it and start it again with the same
+	   configuration and state directory.
+	3. Source: start `bluetoothctl` again with the script, which
+	   broadcasts again.
+	4. Sink: ``transport.select <transport>`` on the new transport,
+	   answering the broadcast code.
+
+:Expected:
+	1. ``Acquire successful`` and ``State: active``.
+	2. The sink loses the BIG and its transport is removed.
+	3. ``Acquire successful`` on the source.
+	4. The sink, still scanning, synchronizes to the broadcast again:
+	   a transport is created, ``Acquire successful`` and
+	   ``State: active``.
+
+:Notes: Once every stream of the broadcast is gone with the BIG, the
+	sink synchronizes to the periodic advertising of the source again,
+	as when it first found it, and finds its BASE again once it comes
+	back.
+
 TRUE WIRELESS BROADCAST
 =======================
 
-- 
2.56.1

