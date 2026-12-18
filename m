Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623115;
	b=XG8PsR76df1tsvBpRBB1OmnP3dLHsFqVRQcxS0D5lj+RbXE1xOO43hPuT1icX2WTRztG
	 fCU9y+6NihIoEMrKdMfstOu7uSsFHiYWhJA5BPbHdA4P+fxZkNCkOyij+cLohmLTWWk19
	 IzxvyZ3TxZSy6AwYnQSnPXnKnrwEGDKq7MSuDwbZhkkGPK7krSBAUDNepInMT9y0/J/1B
	 aekailJnWszmmfoesSk+fVPXybu6RWx2tRGaQg/ZWdvTPGsrqysT4s/EwjZG2VN6+pQk+
	 k+WMmB3WmBll2XJsqf9nLFL4pxW6FNqMKR2p0+V2UXjyiFcpRkg3oVRHN4HGgFowEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=UlvcAIMHA2PUUzskn6mJ1kelR9XDWz3rMKMZAxP03RM=;
	b=NvS9kMk6U/A/i5+zgXJuF8RfO1nUPHDiUXr5HOjhUaRt37i8qfhTr2GKGtx8yJqrNMeU
	 L8JCRZyX5i/oqdA1DSJB4qBKnxsepakGXU7hc79capHECXHDc9iuaQLljGtlOtQdgxqc1
	 hq+iSUI/UuUgxa0CcctzxauMV9mhr2/qfbgFcoikV68m/jUqFdj1OHumMU2lxd/WE3VCz
	 IGJs/BG31REBYvnfasOPkpazdtsZnQ6qHFN+Ti/9+ONL1e/skGl0+5remZIYUbyV/VV9j
	 MwNppnUxnrQ1goNA19x+znQCBa7qaHvThuaBHHwiR+aDGsENf67VKpNcbtfXIKSg7kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1OmnusY;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9774606A338
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9774606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1OmnusY
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so5611370c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623114; x=1798227914; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UlvcAIMHA2PUUzskn6mJ1kelR9XDWz3rMKMZAxP03RM=;
        b=N1OmnusYzBsSbPqOXLJgOQTsxq7PToR90dGuguVHyH71lKgaHQ8J5W3Z+vUoTjvB9q
         py22gViDus30sQOfb92XoG2WJpUt6H1sqnvWQhLftF2yaZyivwourDmfmk1rgsnmVnLj
         L0/fYwxsLn9IhzZd5xV6Z/T/1YchsChXf7Qdn/kcjEZaJztbuy7q8oNdfCM6siDBcxbi
         yUMfZjCHRpt+nhOgRBdVFXAqedQIWhZoxx6SavTqZaJTG/r50KUJq+rFo3cETqAXuvqE
         CceCZNscVCZPXfCXejqSiEp41FMcqJYGyb/4IY1jCI3n0JjzXhA4IM6UhnFuqrBR+Bgc
         V78g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623114; x=1798227914;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UlvcAIMHA2PUUzskn6mJ1kelR9XDWz3rMKMZAxP03RM=;
        b=dmbmXPNwqCyNrVbG3GJHAhIjCjxq6/K0YcaxxwH5YXn7VFVdB+rs8C2xxBS7g7TdZ4
         NF617iZ9eUxenz+XwZ8H9sOapychloQfUK9HmcgZKzq0SnrZzC1cocdXp85h6m1eHav5
         0bjaXpsHqOpV9u+mKoBFdRLEVa8KBSqFh/WRpkx/DAS+Wjf7xL+5hnkYQrd/DqmqpHHD
         etutO85rpA73xZ4it1tSLrVwIbRfEYzQpEbzLjTsNOrG+W4qWq0keAE9e0Zb+2+FkqxD
         QvsL8AWex8jck7oD9zwaeqy5MCMUBYZ4GddcXUyecGkuA6Cfh8llh9/kJgBW4d8zEqMM
         IXPQ==
X-Gm-Message-State: AB4q+uHOb/Gz9ptHpyBHasnhUv8eNAfIzKHIquueriAgMRd0XAjvIvuR
	Wi4jWnsh+23OMzRj/oGMtfv+9VQdMl/q/Zzer1rGyINGUCtJ5UzLCGTJZUwUVw==
X-Gm-Gg: AZFdTZeukuDp0F5a4FGmQjZJN6CL56rsbO37Fxn+xfCyy88dKFwIMPbOh0iEDelePdR
	FwxC+ZLRbJXc4gWP5gLchcw3j+p4Y3DKwhHUkLnGCaeloSv5OK4y0BnisM76zTBJ5ELl1Y3tBSo
	YZ4Ss0mp/dCTU7by42jPXpVfKGiz1YQZkxxXrnuFQQF1EQTEwGv0JIy/2MTP539GnLx0QsLGAjk
	OUwk9o83hog8x9tMgK6kDKzCq9DLXXR0ogpZUY+nSoWU6GVYMFzzAntSTu61IL4cMB3jlIXMzgC
	w9dfBYMg9RTlGUf0Jfh3fXBx2oPbm6wHSPuLNCSBJMMKo+n01lk5QKdi+GgNwCHXO+JD/K6Jmzs
	ymRgfSBHI5nKm/DMaQ/WGPg8ntRXTdqDyuEt1F+2BZnXzAKKCVgZq3beREwdY1+I/Oau3AJNBQe
	XXoJB1wC984gcmmzaV1bdTk6hduQ5dnM7d/qCEtBvt3XvhytBExpZvcaxAdI6zKreOZILtCMa1D
	RRcVnH/zVgLZq/pMY55gFXp4ZBfbb5VO90p1Bby8zE6lwtz/3+QVTotWZ043gdPDPXr56jIRp6Q
	r/+ZBjxIFn9QEIXJzSa8J09khYe2HQ==
X-Received: by 2002:a05:7301:9f0a:b0:386:2184:42a7 with SMTP id 5a478bee46e88-38a725853a9mr8931972eec.10.1797623113779;
        Fri, 18 Dec 2026 11:45:13 -0800 (PST)
Received: from [172.17.0.2] ([68.220.58.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm20393148eec.23.2026.12.18.11.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:45:13 -0800 (PST)
Message-ID: <6b258d49.65fb2266.362fb5.99c6@mx.google.com>
Date: Fri, 18 Dec 2026 11:45:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1278214185250831449=="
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
To: linux-bluetooth@vger.kernel.org, asbjorn@hanafjedle.net
Subject: RE: avrcp: Cover Art in the target role
In-Reply-To: <20261218073523.2713073-2-asbjorn@hanafjedle.net>
References: <20261218073523.2713073-2-asbjorn@hanafjedle.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1278214185250831449==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247631/

---Test result---

Test Summary:
CheckPatch                    PASS      2.76 seconds
GitLint                       PASS      1.19 seconds
BuildEll                      PASS      21.27 seconds
BluezMake                     PASS      329.33 seconds
MakeCheck                     PASS      15.10 seconds
MakeDistcheck                 PASS      156.81 seconds
CheckValgrind                 PASS      372.59 seconds
CheckSmatch                   WARNING   335.17 seconds
bluezmakeextell               PASS      105.56 seconds
TestFunctional                PASS      1888.86 seconds
IncrementalBuild              PASS      380.63 seconds
ScanBuild                     PASS      1265.26 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/3071

---
Regards,
Linux Bluetooth


--===============1278214185250831449==--
