Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304780;
	b=f1npnYx6Tlvb91FH8cNxpASXgfpZ/QGqtuFesjByJ/0yYv6aNaO/C/MUmEYMgmEZjSc6
	 npUi1oOzx/PS4otiqPhlaPVk+1yyzlPOcVxpN0TJDZWAPqqgXxzVqCtYy/023AALDutoq
	 9wkDqYtlvOoH98ViBXbhOXhRSNWxQtES0SMVkNuhFaqLEDxL0ngtfhPbUFwG+9lvrbUNt
	 /VS6MUo1Xpdcc9cjFV5W20yG6ILnni4nJbvBeP2kPIeHGqByk5eFklAk0lc4+Pi70IeeA
	 SVVwFeJvv9scnhTD141/MDwEX9bvJKvNhkrVYagWXduqb4zUNM9t1b9Jh7dLmThXirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=f8ulvd3WJ1V/K1+0FsO70eUrfaoONPu4G2IVC4Abr3Y=;
	b=hBqrRzaB3OFFneFUhX9XU4KGoTngz3IK+knMMzEPtkxJ1ESfCYXbCP38KyEjTFJfiMdI
	 ITc5Fe/PT1w08XXA5tguQtqcHHBs1FBqcRpP49plYILGxykFtHC1j3T3Ua9l2YlRr6QcO
	 yIDfJ8U1m2As2ZxbaLHWoxJ4Oy81Zj//OFnIUt/pNA7GaDsWWV1i39VzrpfYdTH+YjfQ2
	 utwW7zF+aLCREcwAc/bHS/8YDGUkSWTL1VUiIFS2EVPmu5erRBciOgSvm5Yp4S1EqSKsL
	 QsqRCPcdcMNNYTN4tTUqzx7m4dsDIZAldSktdLL2Cwgc5xfOLh8MC2OV1SX6lxd76Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tmHZj+b;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A6F606A326
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 17:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A6F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tmHZj+b
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so6339668eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 09:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304779; x=1798909579; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f8ulvd3WJ1V/K1+0FsO70eUrfaoONPu4G2IVC4Abr3Y=;
        b=0tmHZj+bs2YOsXrSu73jRWPGAt45Xv8byhWnYNSqBk+9ebjnUSg8+HdcNPwxAjMMn3
         qnG4i25oKyy5ykIO4c52K67LTSQ+MBqrOG2cUAWE8a213i3eV+mbfcYdmUqrk/863wd3
         ebm+7BUJ7LqaLpsCd0ulbgGv8R2slkMtrvs2+zGWHtKUHlbbL6NA4qN8bYFeUrKq5DdZ
         vb500PplCUpTnNFTi2yeWeqbod1x59zjeM0Ck6pzZcy7VPyMUYa2X2ZwNYBgdldYEgvN
         cGMScwcqaB27Ea1AEE0oPO0I89dAUc/ZCO0v4jcUhNRIAA6uz1XhahhuLzgUlSJMPwG1
         o9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304779; x=1798909579;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f8ulvd3WJ1V/K1+0FsO70eUrfaoONPu4G2IVC4Abr3Y=;
        b=gjEFM8vq1aZcxK7M2pilgP8gT2rujDX4qhbRRy9uE8ntedDTsugFpjsIHqPJG8jd4g
         OrqyaJO+a6U3NRuur7DuLnU6Z6GW4fEM0/3j/OBpFsQmnrfmECL82z273zNhFkFmMEf4
         Ae7kVlPFKxd/yaRanu4TvM/zjw2PhfE9tTEDlJ8Kq0Hpp0hrNltIxD7jH5qGLEsiE0Lj
         EfqK/blWWnleTfcfp72sr3EFtCB2M6jr33UliINY4rHqciX6H74v+bFPBGIoVz9mYhby
         t7LXsV5gvFI9PmWqMZjKKR0qYk+XHyMu7UpCo6LkfTZYUzSqClYyjb9ggFno+rEJHTqj
         RwFQ==
X-Gm-Message-State: AB4q+uErzSSZ3E+5esECGWc/U14GHG+uLZ92GaK6KYkpoF3H+JTkq4Jx
	bqN7ieuvxE6+OHC1XvxZQRoBI3pK7MgLEOPV2EVEMhpzR1RaM/0n7zzY4GYpUw==
X-Gm-Gg: AZFdTZe/azGjKwOPI2Fkm1XzvkjvTDt76SgNaJKjTTUF+BbxYNq97eUAvh+rzeLMzEW
	K1Gdi26AFEXWMNVcZabnyA7ZekkA5Uau3w6MFX8wALV4eVWD9EmnOEyzmvVM1uNxYhRjdIgFocw
	fZV4euKDLykHmSp4UOJ4pNPC+qHKAp5/GEkBXR+gNy52UQYfvksB4UD1QYLGDHxwk5bUmtptdEq
	qv+UDeWGL764pL/ijZL15RmO+08jnp/CwWomnEvBNUt5N8hrgHY4tyJyc+a7w3exrw1nYA0vApS
	8pIfHb/Gh32caY9E2Vuirng7jR8PPzMnr0ouLxUsE76Y6JJ8cHzzIJp434A/mXpduAYW9TwLCld
	tbQqdSC1Yggmm4saZ/U9L8KpoainOJBws5jsg+FbhJeRRHZ4nemMBcAVLAekk6x2vakEIBDS7zE
	svdlxGkVeifp3XxJeTFfZddtE31SWBEEN+1PrTmx7+bAJ/d7YUUB9R7tFjEcO8unhL5Q7gTzRlV
	6Zocxr7wxHHc9Rf5tmxa2WEtY/5haKIXgpFykO3qTU3fGixSVd/FnqnhEzW0U+r7ppQxQ66wwOD
	sgcwhw==
X-Received: by 2002:a05:7300:372c:b0:38d:1c2:d942 with SMTP id 5a478bee46e88-38d01c2db43mr20373363eec.22.1798304779263;
        Sat, 26 Dec 2026 09:06:19 -0800 (PST)
Received: from [172.17.0.2] ([20.25.153.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm31204506eec.5.2026.12.26.09.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:06:18 -0800 (PST)
Message-ID: <6b2ff40a.44cbcb15.ade54.ebb3@mx.google.com>
Date: Sat, 26 Dec 2026 09:06:18 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1097885151800617862=="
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
To: linux-bluetooth@vger.kernel.org, arsenova@a7snv.com
Subject: RE: [6.1.y,v2,1/3] Bluetooth: hci_qca: Do not write to the serial port after it is closed
In-Reply-To: <20261226113552.1325999-2-arsenova@a7snv.com>
References: <20261226113552.1325999-2-arsenova@a7snv.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1097885151800617862==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/hci_qca.c:2081
error: drivers/bluetooth/hci_qca.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============1097885151800617862==--
