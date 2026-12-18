Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622780;
	b=P2DHclSE4zaRWPIMLWM3YiKqvEqYSvVCQhY8aDwhfyOU5Xf1rn4FbDc6yWuqwuMY6rtA
	 bmVrqnmyxvkY2J/tUU9MrKSLKSlujpYbTyjwVU59mric6oq3UAO4adtW/obl6gEwJ17s/
	 eAyt80fzBtxlSIcUs+boo6zrU3FOWBggPzbLbnxAE3S8+GAQ9fcg9X6/gDvXuhD6UeyDf
	 MQ4eKa0iDc63PD1iy/Efw0iuXUGtdaPL3YD9UfKTcsXW5pZ30JlepZ5MhIiFNzViBc6AG
	 YQ/eBJikhanAGlZuou3y6k6CZXjAtP2z9FFQt4x8wiLEZzuW9ShSS64IvRu+36qmjqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=s3HWcmyMdiiIEpRjhT1aOeJ6yK1jT0bJpbZ2hqW0YuQ=;
	b=e5oH0b5RAJkH6pFtxwukS0gFZMhbK7AKxU3uIfuw0TqahiPpKY/Uj5tH4hwoJGS6ma6X
	 kbHtJ7j7lgVmypi29L++8vba2RcdY9WJb/87wHz66bPqm2nuBGD3D4PI+iCP/fSttKvcz
	 MvpRTo8oN/Ol08Z14MNfuh53hek4ZnyKe9DMOP9fRH1Eb2pKDlTaSszgPpGA+XMasoYJX
	 bc3I4H/4SoQrH1FFkrWqxJjRBEc5mJdFtLXJMo0jrNhgtjJJ5LKbrPCUAwmCPmUaN366L
	 yXp9Hx+8CoD9Gw5wNRXeEeI78Eq3FQ6Nc78DIR7nYKdWMxdnxzEd/g6AKb35CU+h6PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNwepdBF;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7113606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7113606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNwepdBF
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b877050391so587675a91.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622779; x=1798227579; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s3HWcmyMdiiIEpRjhT1aOeJ6yK1jT0bJpbZ2hqW0YuQ=;
        b=NNwepdBFk72QCxRg87JswF5rn3Q/TWZ1Ek0jjaHgRCidA+qP2GoT4tsBiRjYuCb9Kp
         srUdmo6pTAFWM2Iv/KLGlrDuBP994TbuRf5MDN4nxMaijERVtzP2s1RTJVAQww3DC1f7
         svlYoRyZwhqZng6IPVvnhuOqyCL1x3bNLyILy/xRBEBFO2YyaEE8mOzGnuQ7ZODABGnm
         z9J0hiVBPkoAN5Ixa/MfJV+fUKW9JpL9Ms11ll7NFCxgHOstWS96XRZswKh9O9paHd9h
         MAL7v30a7sqZfyB9RIs9NSRiOIsAB8k7aQcFA4QEJF7HlhMakLEVoebIXXsEN37TK5hh
         QtCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622779; x=1798227579;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s3HWcmyMdiiIEpRjhT1aOeJ6yK1jT0bJpbZ2hqW0YuQ=;
        b=GfL+JG4POS0NNB2GlWHQ2MKaW+dy9VXIqvQX1omdOPoNOHfYtvyOhMKkKcGW2SgBdC
         3RDu3iRzj39xTcSY2AgodiPZRFXn/UspZP/WeZ2X7fgZGbpMfuDa9tPCXUiVgJkx2yqD
         yHXEZtEgq5rgsymBBADVg5hSt/QnvJZGdBMS6WiwTmiULnGHg513u/eTQs4zrK7I71VO
         OJRkPSR3JeVlDFaWr/1xPjDIBg6wTVz9zbYFrekF6J2VUPbI86VoP2+p233cZWJDv2Ti
         kEhFntRIoiXkEYjBBO34q7vg31lUPKniorOcNAxBwi7VTdIZzvpoBOy1lAWz6vcue604
         XBwA==
X-Gm-Message-State: AB4q+uF8x4aVywuESv78DhCDE+D4B0j4fRsh7DRUIKH+ighSGDqRUtS0
	OZxLTLYSaZ8eFOOho6vXAysVanqwoixfLnaIEe0S2wspOzcMtNXnI/efFTpNoQ==
X-Gm-Gg: AZFdTZdtjQq7U/XHXbjJqOwppj96fFrf1h0plMjQIebiH7KfY25HV52wl5DfS2xUbO9
	Jr7CBrenYIi4BLfDI/LGcCGc8Fx3gehXr+ucIMXWUiv4HUZGO8sBVBFwu2kh4ec/7ny2dRwc6f0
	Ve2fAMFvX62/jD8caQ2e7e5+q9+g8yz7l1ihNRLCYsetZVx7bFQ0oScnYCLl6aI3yj9levf4yCK
	9sbMphEGROppaovFWXM8XNARArIBTnu3Zx5i28giyBupuaTy7jivNkMTuMn0Ghf0A9O2YBxWoP7
	aF/aEfGuPnNg3yN9OnoGhhyily7CyCwBmYCwAmFwpQfWtTYcUiyiJnhh68ny1ty453n4JgpGpOR
	659lm6r+WHZMavz63x4G+eGmLZNz2FG/QWWBYWh5MvbraU2DbRmAiAbT6eXJUTS+ucBep4jAz8d
	1tzPd/rxCtMwhKRYR/d/HOdheoZ6EzsIw9US+lTxqJx58tvC8RwE1lOgNARPQ8DJzx4DBw1PMHE
	rbELF4Pj+vJPtmUn49WrnKnE9Uod7ziYU8YAozmkIA78kpZ9Wa4Q1L7q/9qOlHN1VwxUSrNtR74
	cD+dxuC+j84o9kkSNsFYjHn0ufGo
X-Received: by 2002:a17:90b:4d8e:b0:3b8:ade5:7aa8 with SMTP id 98e67ed59e1d1-3b9a552f7e7mr557618a91.18.1797622777717;
        Fri, 18 Dec 2026 11:39:37 -0800 (PST)
Received: from [172.17.0.2] ([4.155.198.17])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b4602esm750871a91.13.2026.12.18.11.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:39:37 -0800 (PST)
Message-ID: <6b258bf9.f305cec6.16ccf0.9531@mx.google.com>
Date: Fri, 18 Dec 2026 11:39:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2019825100457729693=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: tools/test-runner: Add optional log path to -d and fix --emulator
In-Reply-To: <20261217-tr_vs-v4-1-b0d2fa9a6dc7@oss.qualcomm.com>
References: <20261217-tr_vs-v4-1-b0d2fa9a6dc7@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2019825100457729693==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247415/

---Test result---

Test Summary:
CheckPatch                    PASS      0.80 seconds
GitLint                       PASS      0.44 seconds
BuildEll                      PASS      19.88 seconds
BluezMake                     PASS      308.98 seconds
MakeCheck                     PASS      14.67 seconds
MakeDistcheck                 PASS      144.87 seconds
CheckValgrind                 PASS      346.82 seconds
CheckSmatch                   PASS      317.79 seconds
bluezmakeextell               PASS      99.62 seconds
TestFunctional                PASS      1830.46 seconds
IncrementalBuild              PASS      311.92 seconds
ScanBuild                     PASS      1188.39 seconds



https://github.com/bluez/bluez/pull/3069

---
Regards,
Linux Bluetooth


--===============2019825100457729693==--
