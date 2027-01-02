Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798909901;
	b=cNRKiRKfOOBXxhN9B34TExl1HnjEj2nUh+M2Rtzb8QOhv0IG4W+2Iw6qZu6d/0Oa2teL
	 lQHbALrGiG69+7wQvV2fKUpLlYNintPppbkbFQjHen2MxuYHHy/rgQmmx55fUW19gd/HU
	 6aB7P7e/W1eXdE4IoKqBz10Kh9EcbIUd6b0OLCmIN0sSJt4IgOquMe+JqeqAvXePxvH5h
	 SkAq9umboUHNlQ3F8H7AmYIaiIZR5kjcjblJswVbS+m174oX47KtFPtooZ/UcYp6wBnTW
	 gL0mGpvr8Xe+vUbjpKBZU6TtT88sKSPsyYS2fbDAHR8sJepYcXTlQRd14Ad4qG9Sj7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Pkza+uE3rwY93cvK51/UK9OjaRJ1m+gbzDVF+5JD2mk=;
	b=TZ1Ok+9b3lT4QoN4h30KVeytJ7JNgH8Aj62INmGRKPixCqUGFZQCtAJbXkJL7yDuOA6A
	 Q3HVZJp1e/TcWY15Tws44qxKSJjg+RPSA3EiHca5rJIK4SEVFoehQtIp0PtwzArbqRLEd
	 bQozvDAJVHYFljrO0OGk9ksmYnaIj3dL4hu5mrdIKuhLyc8/Ujsoh/6noQUkde2sLFlBp
	 Rk3QVu3OY0wkj4mJNK0rtMUjCj906K/9OR1N1p2Qnvggl/C3MUjEGRaYE17RbM8elZi5O
	 WqwfIqHUg9ypjvvsAcwOeJhmRhWBZiDqqRcmAqyaQ+ZujRIgqyGFBg90DxI3ZTDSnug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDgjARyJ;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096BF606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 17:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDgjARyJ
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-48e9476e26aso3500738fac.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 02 Jan 2027 09:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798909900; x=1799514700; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Pkza+uE3rwY93cvK51/UK9OjaRJ1m+gbzDVF+5JD2mk=;
        b=LDgjARyJE1ZJTUdaund9NOOEenouUKZOPTYrHgmtEMDYiLi90tWGdzibroRXBtHLOc
         ri5j1/LIO5/y68qmNisUqJVNPbIfBYVHSk/itf3V8xlY2feh+8V44qG+jWarBhK72okA
         pKRDDlrr2uoXi6Za7miZJ2LnxN24/Wigr8FMEn8WitRG6E68FQEydLTEt/H7Rz+E5CF+
         1tmNiqHQx0kzBPxsRb+G8UQQOaspGiocJnL7xH92jjWUFg76ktkg2PbrjaHn5yMcsf6A
         utkhC37haCUYmzEjyWDm/mgK7TH/+RoUy0o3WegOTEYCRToF0cNM3dij5vt4OwyqiEdo
         mypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798909900; x=1799514700;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pkza+uE3rwY93cvK51/UK9OjaRJ1m+gbzDVF+5JD2mk=;
        b=kd7D8x43GcMRmD+zWzi5oJFlrKDZN6fl/jgOBkHdfx31SZQpicEqT6cGsXtK0VCSSp
         mYCPEX7L7Ojex3GM2pXqZI3gvhLnrK3BzEgLGtTAL/pKfQp/epT4ykzpnvFV/nbXtxk5
         lnWA/bAKFMyCLkDWipg1nlT82LdOGf2Auz8cSb9m7lmxvt+IAKLbV9DiLqLlexYiYf00
         LQ8r043ztTGYlvhEVxPesTuo/8NY/GKVqVyWszs78G2ri5anMZk255Y4VzlOA8SEwmfQ
         TYVW9lPFqkiylv6cwMKNXZ8UMwqycB41PCR+TKdzgW/1rSaKs2l6LLASaz77BBLasb1T
         sm5Q==
X-Gm-Message-State: AB4q+uEhNR/LHyRF8Zzb8WtzOWTJz3jKzQO0HTQS89fC21Ro6x7UdyVj
	PmQ4YG3snk+0qXjxo6vje146o9Pde7k/c/yP5GqKQ05P4hgBcCADMypUJlqgn1Bo
X-Gm-Gg: AZFdTZdUT9cYYeZHoKjiGai/V5XZCPCEXuL2L/rImauo1Wk//pydKbnr5C+WT6LiEje
	406Kb9dP6TIRskMhUawQ8hRyKQqrj36oWRRjUlSEvro2TRO3G8eldl595FCMp0KQGDS8ThDIDIr
	PkgchRFuFMxWQSF/zUFPT6evL+99pX0uI1lBkTgfUB9lj/o3z90iLXOkftilGvctiwB+jXPvame
	X81FiklDLPl++qz6Up12+Mu8eJZBluFEdJpA1LyaB58Esd1PvdY7A5R9G8SARiAIzl495E6YTxB
	Ztizx7yy6oagbNQytCda4sNlGxTlsfNd/kK0QonVX4VN4gPOTyd8Ye9kSV/r8CrSciKaFtQJmY2
	Qt7hwW7RboWLHUnh5p1gBHD3BGpjR7pQdtUhX4R7xQRSjPzVbjjs1bpZiqtyR3BdyofMR4eRWLI
	Msse/j8l7p9cdwGMX4KyFl1GcEPB5be0iIK7rob7SlFiYaYl6N54rzGQjMLAc0vAICQLvt6DGRV
	LqVdDFCqeJy/5sjOp0yo118xwqaY+nfLAqduyZMoqCJepr6AIS3jt3ZysubS2WGbai4Hd1FYNPR
	5B9af5NzQA==
X-Received: by 2002:a05:6808:1783:b0:4f5:eaac:5151 with SMTP id 5614622812f47-5899e4b977cmr30096856b6e.39.1798909899848;
        Sat, 02 Jan 2027 09:11:39 -0800 (PST)
Received: from [172.17.0.2] ([20.165.109.134])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566e1103csm30047754b6e.17.2027.01.02.09.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:11:39 -0800 (PST)
Message-ID: <6b392fcb.68f5d52b.1b8811.5c9b@mx.google.com>
Date: Sat, 02 Jan 2027 09:11:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0964890777874423735=="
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
To: linux-bluetooth@vger.kernel.org, pavee.zheng@gmail.com
Subject: RE: Bluetooth: hci_sync: Cache scan response and EIR data after success
In-Reply-To: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-1-98c36d86af92@gmail.com>
References: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-1-98c36d86af92@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0964890777874423735==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1259011/

---Test result---

Test Summary:
CheckPatch                    PASS      1.21 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.54 seconds
SubjectPrefix                 PASS      0.17 seconds
BuildKernel                   PASS      28.40 seconds
CheckAllWarning               PASS      32.04 seconds
CheckSparse                   PASS      33.88 seconds
BuildKernel32                 PASS      27.94 seconds
CheckKernelLLVM               PASS      28.01 seconds
TestRunnerSetup               PASS      661.53 seconds
TestRunner_l2cap-tester       PASS      17.01 seconds
TestRunner_iso-tester         PASS      14.90 seconds
TestRunner_bnep-tester        PASS      3.11 seconds
TestRunner_mgmt-tester        PASS      87.74 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.52 seconds
TestRunner_ioctl-tester       PASS      4.55 seconds
TestRunner_mesh-tester        PASS      4.43 seconds
TestRunner_smp-tester         PASS      4.29 seconds
TestRunner_userchan-tester    PASS      3.17 seconds
TestRunner_6lowpan-tester     PASS      4.38 seconds
IncrementalBuild              PASS      29.02 seconds



https://github.com/bluez/bluetooth-next/pull/1495

---
Regards,
Linux Bluetooth


--===============0964890777874423735==--
