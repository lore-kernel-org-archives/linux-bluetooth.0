Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308982;
	b=c2n8u32CSBVxTWKIPF8tB2EbM6c8YchA9QWxq+sqOc9x71o6+VXgFVob06WB0n7sJTzo
	 64L2QYLG+vussAb6+7yq8fFnCWgsA8PkziRULML0W3Wplx+tFhHzllvYa1PLSFkQMCkh5
	 /rD7K+q4VT35tiKEO4t8Z3YcItwws60RShL3YHDAd4m1Rby7VCHdLXur8fiOc5WNznQQe
	 gSNQdfrl3xznCXqkwIohxnpPcTo5gCE177JZB0djqXIHIk3E+hT48bzAbNXAn7+ve8ZEd
	 XLL+GLHpp8DBKOP3FRtFu7/3Y9xP31WaceCx6S/FImYkdcs6L8bDJP1Hs+TzyHJN2ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=mSAdo0qJTP+Yr2vvpuwBs58g0N2MR/BFs3rnUdK9aNI=;
	b=mz+dIxARBUGwLM4P3ZZpeTxjJ1uj4DIiEfJKf5V/Mhwuephdf+FhNr3BSBAxmjKw2PAx
	 5qLNJ0fn+V4Ml2QxzqGJJ6PEEEe22rPlIuVJoAAF9v0ih79KVMq/eaxD2FEIiMoRL+S5A
	 VDRd78ZrhuVbDSziQKHzu0ZkCDRDujRHxmBj8uIyybOpIa6vOH0I5eXa8JAV6gmxu9a5e
	 MwCXlXVScPTG77P7/z/49KSW6CMr6q0bwbPrPStamQ61IWr6OGX7J8+1j6pCbzddby2Pi
	 60zFt5HGxe3Np9T2zKMF4wNIo/kDUALL3vxqaySePr4rzejgHKmLyq0V9jGphEvTIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3N0KrWj;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAE0606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 18:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3N0KrWj
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so3979504c88.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 10:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308982; x=1798913782; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mSAdo0qJTP+Yr2vvpuwBs58g0N2MR/BFs3rnUdK9aNI=;
        b=a3N0KrWj7vH81SIJIAvuB5gEVRs7XDZ09vjn/ivP64Zf5YbU4NMd7GNufPTPk1Bge1
         Rbx3h0huqZE6TiYqtjHwiXqxID7MrKLoIyal68qRAPCR0gMohxePQYHmTfqK9K17siC7
         8HAtiMyFL8E2fnOgHvXWl/eU6K7pxaboYYCKPx/aE/uw7BLbF4TZ0KahLjbmoXjIdSce
         n46JglWdZgqzyGtfxc0XswwMqptouFrUL8zaQN4d8i42ToyUffILw7nx36rikuwZUkOC
         dfA+wdhXjQIg2iF+3g2HiSjS8TAMh+Jel8VuE0I+PKOiIr7mWW7THqA5kyj0FjxAw2Ij
         PmAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308982; x=1798913782;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mSAdo0qJTP+Yr2vvpuwBs58g0N2MR/BFs3rnUdK9aNI=;
        b=1dLesayUbqHsOytF3OdaHfPMR8j70PFUPMByI9jVgctDvAZHz8NaKDfi/VevXZmOgH
         po3brAjegNyVYeamxXWMlSmfjXZF/oyunQNRCN5x1XzeZgjlTBqIk7pD2fBbKQl+Sa0/
         y70YTDNbB1TTQbsifpLdiwepEFDanNvzvjW0a2PDPgPmhEwG8EaeYvjBV/rOT0qi1RJz
         BEKinIJ8CaS10aZgHul5UN1BDWEwz67b0GljXxloMFIKhdK81FvShfbjq1cErJmNI9Z9
         YW3aCOIGbDBB79lsz2KAGLf2MqqtI0QZwTuvfNk/oGrJYULSziVyuhlteTLqL9COPZPf
         tyUA==
X-Gm-Message-State: AB4q+uFLDyITJ08EIe3e4Cu7f87QUSEzraoYSSaKmJLZFEz6h/3FxQjj
	9MdOO6eI+MJqtdRDPoV7j/TdffVgDPgLDFtCJ/QgXehMf07XDXRIwog3MNbh9jIR
X-Gm-Gg: AZFdTZdCCnj8PjXuhbKhy1ZpHCkuBdPm2BRbn3Ys5c7UK6gRJRksH7UbUhU7wSMGqtz
	od7SeXfg3YbS1ittl29K90SKwPe3cfkG4IjpiS9spyrM5UNLdYBz8w8tTduvx1yg8ZqhQZJFr8s
	ZdZqHctaqAbLixhazHszzh0Hb31jp6/9GWIT8Eoakwg3jUiiVEvF2oy9hY2tla1OnFY5GExgbdY
	Rq+pqBa8fIxP6h/KIS3IpRdUnSes2hMhn6PSzSTFHt37sLdz82RzQXf62WDN4CjZ7uWcr8mWIqz
	vkY8CpOD/hCNAocveaL6ecW0Ilm/13ZS0HOhwXoYPI+LhkUOvkmqc8oPj5YON3X9vMzVNUiRjRb
	g9dmm81qcRM7WPBstINFAncaQDSSBGK4aNc5TkIdioCH1DsdlpVRh/AUavFXyg9eeyjStg2nbLw
	b7geDqTR037kyncpgrHG9JyBHQ7Q5onFV6hOUu6fdY4PZm8SWwA2x99ujLkLvNZlWhKuAeIcmJR
	hdaFnAZqFLpSPoM6GoEdc5MsA4jKtO3aGWmuXlUcSllK+ZWAD0EPnNjySnoILo+j0ItW0tPphQf
	xj4rcJw=
X-Received: by 2002:a05:701b:4518:10b0:1b6:198c:ef32 with SMTP id a92af1059eb24-1c9b7414425mr15440111c88.8.1798308981497;
        Sat, 26 Dec 2026 10:16:21 -0800 (PST)
Received: from [172.17.0.2] ([20.169.76.177])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm72427765c88.10.2026.12.26.10.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:16:21 -0800 (PST)
Message-ID: <6b300475.4f5aa1e8.19a52b.45b9@mx.google.com>
Date: Sat, 26 Dec 2026 10:16:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0274213200368596348=="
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
To: linux-bluetooth@vger.kernel.org, _@tawheed.cc
Subject: RE: [BlueZ,v2,2/2] test: functional: check the CCC restore in the HoG restart test
In-Reply-To: <98C5A6DC-D5FD-42A4-B002-804EC3778946@tawheed.cc>
References: <98C5A6DC-D5FD-42A4-B002-804EC3778946@tawheed.cc>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0274213200368596348==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: doc/functional-hog.rst:329
error: doc/functional-hog.rst: patch does not apply
error: patch failed: test/functional/test_hog.py:442
error: test/functional/test_hog.py: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============0274213200368596348==--
