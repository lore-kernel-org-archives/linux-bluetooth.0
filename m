Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081754;
	b=EpLtqOEHVoYDkE7LlCTK3Ljb2SN3D52ZvNza3ebTCevxGga3XKkCPjsmoVesdQMwvuR/
	 Q4j2wjz31feubWjnb0LgeSSCQwIFmXviwUPBwCDn68f93qV/kyrczuTVSCrxOhcjiMzTe
	 Z48Z0O+8BHYfQgsmqXugfc2452PK3p6B3Bla83A0FAUpuJzfzt36n+uPIEpUte7qjiTED
	 YDB0ypCBvNFh7WxpjE3mRhmAwGQDDt33K4Wp/GInNCIUM/HpCDDjyufr7iJx+Cplv51o4
	 DKdd900zo1ADkS3hQHBuA6mgf4sNYg/KKbFirq+RtcirzxAJMxH6B0P9m9AK7n5Geug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=2/EGnlN9+dKOaKBH+Hn3AO1VcszVzFpUYTLmMLeHwqU=;
	b=OdfdwI+i8HfqU5DqoCGP246q6iutQYiNmenEp8/oWSTEEJ2+hZq1/YmYujczFDzi6jhA
	 CK0sPNytEzXasTYG4LYfFMNf4XNES2pQUgrqjJ2o/2pOx49fzIIY6UNrObXNF/KW4Zib5
	 gqrT8eqCS3OL5nfxUhuJIZHA4ZApIK59RmdrVFaDZPmQPc+2FEwhEAx27Ps5weMZTx6nL
	 Vv6aAzk9hmP3PVJ/r+MvDUuyg2dVOL958tfUsly9MT8yAcXApjTyutLqI6kgE090gZM1Z
	 7prnmiIO1dJv5x+midhvxtkqR+zXMwRwUOt3oM1mygaiUGjZl08ZfP2bzN3Ywqdyw5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1Ft3KMJ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B654606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 03:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B654606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1Ft3KMJ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so5691094eec.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 19:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081753; x=1798686553; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2/EGnlN9+dKOaKBH+Hn3AO1VcszVzFpUYTLmMLeHwqU=;
        b=u1Ft3KMJaKjI3lYzsJpiZI9beIk+WsMCzcxqohv1Ri3yhP20UO5QanqvNPhZacnQH7
         5uZ2GOfrJgD1kUxbGeWTkA+3/HVOFcyvLhdE7WUIcQcw7MrhhO3UAQRtlgEQrDNaDhPk
         J6IZlEP7eMpOk2u59978SmT2ME8voLqnkial9ES8yA67x5XDqeH1/2tu6/ShploBB1rF
         g2maLSoB1GVjHrn4BaKddS+GselEVWPXYpah2EUx5DN71a1f93xTeI/3fsjamsX4BHIA
         MvfxUJU4DJo0hZ/BR0BpR9E2NEWiouBWat5YIBvNpSIPoqPPdwVhQbKopbYNiMBXHO5I
         sJKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081753; x=1798686553;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2/EGnlN9+dKOaKBH+Hn3AO1VcszVzFpUYTLmMLeHwqU=;
        b=QHVpep/7lneJaYqDAiswlvITDmZq8zpusQUUT9Q2um2znRPTItdH4EcLCO0xDuNJDH
         0gjssgoqpds3na8EVxYMg0vdQNJQgHHf4VEH2KtjRSvEMO8XyEy09k5iUQWRIyp2xxSM
         yBldTcYhPV6kdADE1yYotT1zJaENSiPj7UfvdYD/g8jh01MfwbqvTs2QdFxLMbkEyneT
         c6LVX2JcL+A9Ls7UnGWUMAq75zWfc4Rfvc2ef11LK8yuDGb0VrxXidaveU2EjTPj4jwM
         5AmUfzcaAvyT9SwdkWUStu49/uJyxziIGQDpuyp3DK4duXguDE2oavqQS+q7IdgupKcM
         dnmQ==
X-Gm-Message-State: AB4q+uHd5eiJRHgzlKEUEMmkb/GrjucCxuFavMLYLu1dykjU6SC4taYm
	rvQKj758r7zwu+eJg+JsjeAgOp3JtVaUAWjKLQVLppEzXf1X+CHcO97c7oWufQ==
X-Gm-Gg: AZFdTZdlXgvkziLnNvMrYcsapnCfUsdw4KbYpjj2n43pOMnFNWJs7qTvERr9dy/HcXw
	SP6w91uk0jDV7B7gk+mBYafO7TVLUEXlwwxEr5ukHbKuIpczW4aQliBnT5by69hgNCRWBIkt/KY
	XwLMsyUNfYJqez0uOKgRpzlgz1UePQv735X2HJJgb0rIpvb7LMbMdxk5XAjdqDGz2pKtDo8BQ3g
	2Q/gH78jLl32gQRl+xtLHjRME17vL5QB0K6CHrh4KK94B8G2ShrIanp1IZT4tU/Z1asogt/pCpu
	9ImWe3+6rXGPyOcsXGTyAfq3KeeOBB6B7o1Ps4nKTb64eVy8EmtDuOXDnk8DuAzvqESbumGgM56
	+hEVOanuFg2DXU/cJTjAwLSb5KUC8CT20sfeBVA8/+yoj595TtvCvmirCUFdbHi9LElmEBM285I
	l1ykvoYZNarDYIcWDLazqtr//4kxET7NcXogsHMNIY/MzbJwZ2UAOsPrLma/k03mL10M8HJO8aO
	daFjXiy09lQTyx6sbFW5QqzBgkFE6KAEXmsQdCaNA/+kELPxnEj/l5AcUmucHqE0A8LXGcDPz06
	9fvEpsuD0KC61TN8JD7Ma9bzPs2p
X-Received: by 2002:a05:7301:9c81:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-38b27970086mr9883700eec.30.1798081753305;
        Wed, 23 Dec 2026 19:09:13 -0800 (PST)
Received: from [172.17.0.2] ([57.154.30.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm45577233eec.22.2026.12.23.19.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:09:12 -0800 (PST)
Message-ID: <6b2c8cd8.f2c05935.cea1f.cf8c@mx.google.com>
Date: Wed, 23 Dec 2026 19:09:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7613653641021132561=="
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
To: linux-bluetooth@vger.kernel.org, hector@hectorzelaya.dev
Subject: RE: Add RoleSwitch option for profile listeners
In-Reply-To: <20261223223648.190146-2-hector@hectorzelaya.dev>
References: <20261223223648.190146-2-hector@hectorzelaya.dev>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7613653641021132561==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252627/

---Test result---

Test Summary:
CheckPatch                    PASS      0.73 seconds
GitLint                       PASS      0.51 seconds
BuildEll                      PASS      20.28 seconds
BluezMake                     PASS      320.93 seconds
MakeCheck                     PASS      2.76 seconds
MakeDistcheck                 PASS      149.97 seconds
CheckValgrind                 PASS      163.79 seconds
CheckSmatch                   WARNING   322.47 seconds
bluezmakeextell               PASS      101.90 seconds
TestFunctional                PASS      1840.92 seconds
IncrementalBuild              PASS      324.75 seconds
ScanBuild                     PASS      1223.57 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/3094

---
Regards,
Linux Bluetooth


--===============7613653641021132561==--
