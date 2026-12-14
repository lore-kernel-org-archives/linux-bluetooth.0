Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247756;
	b=0FbRLlxyXDyUR/5cepmMgn7B0FM9UUeJCvDu5XK1EVHODp7oniu8BMZRtHDJ0/IZpYDE
	 yxrGhUyBmHsz2bSRaDxorgZZNXS7imFs7aHp14uQkulOMCmtmm8UsVdZrL+V6QU/oBqP8
	 4dxyIdkWBDohEgXNmlewRUDr6sL9Dp4nKzPbdbaQsSG4WWDrb0kbqAN59urQb5EdoyzvD
	 hVHv5YuK6wXkHe+wvPmd64liN4WBbEt01JzQu41ajiOcRL339FgZ42J+oWFB9P22inGEJ
	 gBEn1mfQtk+jje+5O3QpW6UvqYKSAWwsy88exSC8zCWaZdMdePrzGqvqGEAHGU7Nbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tVhqIsxhsfqQfwgNcRKrHwjx65sHAeaU7WvBEeV/V6w=;
	b=nzfK5LxK8LHYPqA9x4moO+ioP1eyTVpLc3dsA+nMXcLN3rqmupXL4dexeF+2hsStOZKf
	 UriLcrBv9x0N7PC32QE3MlRLeNhWpfpVmYmOrKuB52GvOsk9B3Ix/ubYQQMuQVErdknef
	 dd8ktNHM/XP6gD54PkHSLy9zVn/Xvipvefx9UMnFzUZtQ3sc9nA0DIb8l2KhJUJq7urdl
	 iv/1LBi1T6rUL/mdbx7GaVJJBKjwg4ut42Tswxo/CCem8xOJsDXeT0mC5qMeGGrSlGzu+
	 ZcgNXSRV8XNL/1SCbaDUhERPHMkwj91sscWzyimM/43s35q/sIV+H3o6bxLkkZB7wUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J77i9NEc;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48377606A68D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48377606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J77i9NEc
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5430f70c827so34635771cf.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247753; x=1797852553; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tVhqIsxhsfqQfwgNcRKrHwjx65sHAeaU7WvBEeV/V6w=;
        b=J77i9NEcD7dfy4wojy2KTHo83aSp3p6GZh3+LnO+2bq4hK6ciqvHqiAeyzigyeOhDS
         gDmRWSp2bMws2VLQ+QLRkDqNBFhkZ7s5r122hwhnh2uFmL7lkN4GRWyaOsBJ4YXELXzp
         ymavQPCVtelkKo5eFtiYrlbKKvYtb1NhPsRvSilueIWRv2hVCtqVRhbMTgHpIPhpI4pb
         DfWSf14MrT2xXXaKvA2A5ZAU4nqz5JHpZ7Yy0dx3cegg/NOzsQT4Hb2y5D3jmvM/kaJp
         WuwV+a7OD21HI3trd8txMg1shYIuGtZBWLEpYmqKXGb4ETT6dbfhf13knfDJDVkkTen4
         SBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247753; x=1797852553;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVhqIsxhsfqQfwgNcRKrHwjx65sHAeaU7WvBEeV/V6w=;
        b=X9dm/Hd9wF19V9DrVL/mg/kcWWsjSJrOPN3uvQAkzLtkQv5Pce0rSMkUKE7rJjOEnV
         Qzbw5HLdmM93JmuKsqDCKGVavxbbMQHHuKg/5rjQ5tqkyy2YtZWpLu6g5edP0pFsxR/0
         KY5L0glOt8Zh/vqpGa3RW92yeifH/OpzxFMoEcpqzkIO7aaHWwQOYC2wiMmqfra5gfe8
         GYBboZEle0adXr509dQbdhA6HO/ju8Ffw8/OAucczyNH0uXAPlgOkNtqo36pich7BbOC
         yuhMAWsg6Pot5WFJrV27aZcb2eR43yjb+HrUJX5Sv+0FzcmRW7enqP1X8O8x0OYq9MVc
         ZsPg==
X-Gm-Message-State: APuU4Z+QqT4F//0HC6rS3LUpp1cDDl6/w6aKa++szIMXuDdr7p7k4F4U
	ngvB5wuWNtsm+/5BzsiIoL7c0qJ6gFTGRcYppV5z6wfLP/50tBF9P0/mIujVrg==
X-Gm-Gg: AZFdTZcWIzOG6oCgElAeBkp4+7+lvuDjylD8QKKI/avga/90E7vl10IRY6UptcuHFP6
	gX2aLdt31qR3X4ODDAn6QTK0VUJuIWXJ6SK/621wPAGRWn5d5IWMknNxzx6ee8npN7dl19bBnVc
	ydkLzvsGdsprkdXIzDqNdVTg1VlNGuEwsdUF1k0dx+vL/QAO8we4ej68v2nm1qmlDrHELZzYAVG
	HslgI/9b62YZGCyjdnPvA2hyiYEhY/p+Bpabq7XeKLZZV6St7aQvglMirFFHy35PySZ/cfZNYck
	iFvHH7fIvJDkqH2ctFJrN03FKr0KToaui7Z/uJxKyKxs8nZSqG8/IJovtCy+JLNuO2t1noNRD2+
	37jqnyNsAJKCsbcozg//r9bUhO9OLpMfIufoJDMx8UvpOX7alHdmNRnvuv9sY6SLRmisrG9Y5/g
	VoYx/i6XX9MCzPNFS6XlUVzfx67pF60iN0z+EQS8SIFiybwvX7AtqZofp5xaY3+FfGMlPsdoCYi
	NuzxCE/joiGtnSOdXHQLLqoSMQA0V3GFMDAzI3WrQRy67Hbi0U3vcfVjjmmYdkiH4YYuEIW77KM
	2nNPOmb9JA==
X-Received: by 2002:a05:622a:64e:b0:537:b9f5:4682 with SMTP id d75a77b69052e-55eab5dfe62mr107312831cf.61.1797247753089;
        Mon, 14 Dec 2026 03:29:13 -0800 (PST)
Received: from [172.17.0.2] ([172.206.22.193])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm38886041cf.13.2026.12.14.03.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:29:12 -0800 (PST)
Message-ID: <6b1fd308.17e05534.3ad48d.859a@mx.google.com>
Date: Mon, 14 Dec 2026 03:29:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2402489511437480411=="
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
Subject: RE: Bluetooth: hci_qca: Break endless crash and recovery loop
In-Reply-To: <20261213-fix_qca-v1-1-d19d2caf9d39@oss.qualcomm.com>
References: <20261213-fix_qca-v1-1-d19d2caf9d39@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2402489511437480411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1242611/

---Test result---

Test Summary:
CheckPatch                    PASS      0.72 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.33 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      28.79 seconds
CheckAllWarning               PASS      33.07 seconds
CheckSparse                   PASS      35.33 seconds
BuildKernel32                 PASS      28.96 seconds
CheckKernelLLVM               PASS      30.71 seconds
TestRunnerSetup               PASS      669.54 seconds
IncrementalBuild              PASS      27.00 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_qca: Break endless crash and recovery loop

63: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1370

---
Regards,
Linux Bluetooth


--===============2402489511437480411==--
