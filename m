Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056274;
	b=U5T6rBMMwz9XYJShGa6e1yUtLCBMGi/e0woLItSRO/WLI6cx4NwiRpgidadMpMyLVrj2
	 gooZJUO4sBp6rLsvwTzgAZe1vSS+LB5664f366NW+IAnaG0G4Vdb7GdfNgtz2Ooj5M6KG
	 eLzyU/RS9fnDgJmaAZGVXXCA4xNxL/lZq9MkxqlxU4riu42zPTp1cFx0FtbTRbAvkCJmV
	 VXf7aS7jnVI3iFTqxzohcVnThj1RusrgkT1cTIMHjc59oAdYX5ZQhoLL2xqkbj72K9Lk6
	 PS/u3jZ/E4SBkcmzooGpQldEPi8wPwnEEhasDUiOUrdSFhLvUatz6g9S08ecmZSXJ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=6DmrBWzJ5jPWk/abnWfjmbXQysWATn+5vDOeSb1Zudg=;
	b=wajai3bYZEOlVynrcUXXJ//YZEPrawtqepOVdidaaaSmF5/Vc18q86BOUJinj+R/NUf8
	 uD5L7SMBKqensyj7RydEIBXm0TkxyH7VSuLrQAqbLgpg5ml51biVfjGaAABYuVcViAe/s
	 r5NB8xNibmGlIAtXVgFsQwmv+5uBAjFDFOHpriaPu4HVixthJBx1zrD/MisgWWzHQwZ/c
	 Qb+Ou39ckYshfZ+MFll8k8ES6sDER2j8NknjJ/Wljlb/uMbvm7jYIkX+63ODKaFRYXSZT
	 lYT3mPdDkRpELD0j5/SbKc2Wqklp3lwFb1l6kyHL0R+O5lcy0tLkQp4viAhWfCQgp2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xptywjmx;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1409F606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1409F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xptywjmx
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so3706247b3a.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 08:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056273; x=1796661073; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6DmrBWzJ5jPWk/abnWfjmbXQysWATn+5vDOeSb1Zudg=;
        b=Xptywjmxnbdn9XII6/vYKpOLjraUJtyq3PSti5vEv47wGffGWLPxC6ItcvZRopkFGG
         Vmp3yMlB0jNXZkloAuvebqrsctlfvHL/7iuxQ0YfDoZnExyL4S5vB+bbuq3zhOpqYmw0
         uAyFysJbgJjoNj6tjg7R3JfrPuxWgZx2EyG0Om+i6N+cIQbiY1POQblPKLS4Pl1dMFl9
         NqWDivqAM6tpsi3Prqk7zzbxVxbOAxx/DPE+7uLCP9lx97brltQgLHz9OSJ2rAv0+MRs
         q+gBisF3H9W6ND5kiZ7za/Lb/XKgVIdgQNC8Qqxg+2/QbW7xSHs99aM6rCH2FJK5euyp
         1KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056273; x=1796661073;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6DmrBWzJ5jPWk/abnWfjmbXQysWATn+5vDOeSb1Zudg=;
        b=ePxwovaWJxrWxedKjvQ3uIx4QhSeZ7nBYE+lsDfkkGudQ//808bbYNlKMy/WEt2A+f
         aItIGSd0KD3SXVuoE71OVnfQSITI+QZ0IQfiY7LJVReLP84OQS8aWdBQzyJDOousM20A
         +Tc37vneD6mCt7lcyP687PSIRBYLkF7WH9C7CTBKkT9lBBn4OpA1x+QWrcJ6nZVSdbOj
         brxAku3vlpZHqfMOHX1VSu+1MqKce7u+TANRYORGirddAQAvpS3eUEQb34QqprNWFyZF
         N7Ch8tG9qZRMl/Ftd8DwHRHiHms/jDnGhh4IEF5jorYBCWo5an6V70Rv5DICA3oXvtcg
         Cu9A==
X-Gm-Message-State: APuU4Z/ue2LQMKUwbjMvk20CxbESvWvQ9CvLMnrj+bJozQ5YAKJ1BVMx
	QHCd3iMJ/mPh9z76d1wnK0N5TbSdwYCWMZgWUG5wg5hTScToVVAhK4OoU+hy4g==
X-Gm-Gg: AZFdTZcO7D/WcS5p9bfChK57+ZADuy/XzqFHAlfInsg7Fl5TVwLqr66eFmhF8Ujsb81
	5w+AXU9me8PMVf+FcOsqpPyIylqMWz5wy2QXEmotBO7efgXjpYNog1SLE2ukxpd5pSn43tQ4X00
	RAnmva2PZ3sLQgvBZXWx+KTeJ8W3dr36BxM/gl9WDe+D3xHrcTZRpNp/G9wAibHJXciUNIQlFNi
	2MczuR6BSJwq4D3coCR3O8qfE3xxCL7pb8u2s3CE4DcIWxduVSnyqI+Eb1mUKQ/AMBo3Pz86+/9
	mpr0emNrPOXCYqMRBdFGCFRf0v5emYp8HfyxdXsw0nNEfSy+ZDT77UaBEx+VvWgurpP+DLq3PSC
	b9lhDqSZYdW90F0BH6YVffZ3daev22RZWlx7zW4QbR9RvuuvkRA9UM8M46s5GrkQTbj5f6ogAyQ
	joik/fgIaZjC3oymbkkNY+LDyly8hcXIdHoXL9k6eTJ4Thk5IywfKD4T4ut8MoVqQfnHuKUyVd2
	TZq/PtWEiZnUfFZEMQjLFQuQHu7sK9yZWHQrb+pS6O/pEqI+IGSQ2cBNUBs+5+S+1fi17BtJbvO
	K6dEfvB1snxJgrc4SFA0kFoe240DBxgDlOtpxkom
X-Received: by 2002:a05:6a00:4518:b0:89e:f2d2:1eab with SMTP id d2e1a72fcca58-8c87cf2a12amr29277543b3a.42.1796056273222;
        Mon, 30 Nov 2026 08:31:13 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-164.us-west-2.compute.amazonaws.com. [3.42.157.164])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm14783213b3a.25.2026.11.30.08.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:12 -0800 (PST)
Message-ID: <6b0da4d0.a9f1f356.38c09e.25c8@mx.google.com>
Date: Mon, 30 Nov 2026 08:31:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6100465931651503143=="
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
To: linux-bluetooth@vger.kernel.org, thomas.gerner@muenchen-mail.de
Subject: RE: Enable bluetooth on BeagleV-Ahead
In-Reply-To: <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>
References: <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6100465931651503143==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227049/

---Test result---

Test Summary:
CheckPatch                    PASS      0.73 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.30 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      20.20 seconds
CheckAllWarning               PASS      22.79 seconds
CheckSparse                   PASS      24.26 seconds
BuildKernel32                 PASS      20.24 seconds
CheckKernelLLVM               PASS      21.87 seconds
TestRunnerSetup               PASS      479.58 seconds
TestRunner_l2cap-tester       PASS      13.56 seconds
TestRunner_iso-tester         PASS      11.69 seconds
TestRunner_bnep-tester        PASS      3.13 seconds
TestRunner_mgmt-tester        PASS      84.84 seconds
TestRunner_rfcomm-tester      PASS      4.36 seconds
TestRunner_sco-tester         PASS      5.39 seconds
TestRunner_ioctl-tester       PASS      4.46 seconds
TestRunner_mesh-tester        PASS      4.42 seconds
TestRunner_smp-tester         PASS      4.28 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.36 seconds
IncrementalBuild              PASS      19.24 seconds



https://github.com/bluez/bluetooth-next/pull/1258

---
Regards,
Linux Bluetooth


--===============6100465931651503143==--
