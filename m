Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=dmTn+V4fe7JpX1RjnujLJYMSMqeMFlljnXfK384arZqHPTHzgsimC7gOx1ZQ/dq+yMMn
	 z9puWwtr7y9cxUB8vLSEHBFrZjJ35Hq0ixYm2clWB4DeEKGUjvCL1z21a8DlTkUW3G2k8
	 3sQQUSffv6SEg/oA1pNDSdo0j8FnC7itTzEoyGLEDtAMmwNa4DelSQhaQ4TQCk4uDoXfc
	 ptm1Beqwxcyu1wpOTB/UwUE5EchGN2YglkcyGlobVaAgCUWgFYPj6Z/jzDeDN4jTr5Kym
	 x62Hnh1RLMLWIbddIsvCFOKlDeWXemSvs4W5JCJI3Ki4EAK9pH0C5EO/MbMpIIdMStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=JC+mdvQBtbMT2pMZPtbJ9XTV3OLC88VZIAgVVgs8UvMsEaDdZPyQERUUNweQ+F8um1HC
	 NrVuokOgMHmqQmJNwhmH/Vblou+DsCK2XeUIvgvnajkwB4X6W35YM5DcNh7uiZ9nSWjwj
	 61PcesDJfnNZIGbr9c1jSKBIkat0qS5sC92Do9rdyZWkeD0tcAZwLa2mEWUZOZ2LSXy5m
	 c9CeENjzH+BzpCe3HAUte1X3UtbfZjFooWkQ124BNd6eaY1VppxU4+EisTus4jguTaXRG
	 Q7mhVut8+5itTd12AtxgpETUVmHmMydj1/DxW4ci30biK4suckmZmhcHxd9DzMo4wWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82960606A32F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82960606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91e7af9a67fso23960116d6.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=AJOVI/f8WGbwhItUM/nem96PIXtsgsEibpL/wwCb1PmMmkDQoh9mtfsfTZRlKekF5V
         30de9SeOyUQa7b1ubUszx4HcxrAH1Io+Mseuc7gOlPTvdGHNIN9MWq3+cgnoT9rSgwE5
         CReq73U4HRo2HWG2uM7IGydUtUCON2lkTe3Ryu9TYnZhz4zjVNAzCOqTt4+vX1lvIytP
         pI5f9c3wUc2xsx9eI8HFUpQB6SFUro2TXORs7NQv30LdHeRsEHNR/w+xoD2U4vRxi72n
         Z+EJzFGqo/e7iAT84LkeO/uU1kM/483y3TsZPlfUy1qMXGLqONZ5qszxKuW4baqcTSie
         8/9g==
X-Forwarded-Encrypted: i=1; AL+hErH54BDqwS/BJ+pK2kG4aJQ2T5zyWNomUc1QGOggRxBltip/lzusJICem9uQlrDgtePKTVBaPAtK/1Wo/dnM7J4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnNwJ80pWiVfbka6eeNGxbJIFtYbv266ZyFLFm3jMQCGZIydiV
	qr+hZC9OLHgb/CkbLyjEoOfRwCrl1h7t3HU1iWxuTXys9t68j0sxIJhEVQgm4ol1ayk=
X-Gm-Gg: AZFdTZdQNhXDsXsdxTHfdRz+xRd0tYS+Ia6CDdKiYVGDLX4bbynvmv3+JLYexJTyRW7
	N8FELV5Xowi+GrJgQZb3SDZA95xQZKlOSyMWsh/nr3iobm4r7CXeL/akWtTJ/8DiI3n+3LCOl0k
	n8ne8xzqdTdHXLqLQoYA2fmQFvlFWbNKI7FQk6Sxp0TlWbi5+Wp/KTWtfNuJGp9cAutCZXxfZUC
	vUMe/+wby8rUhHtBeMXTc4UjG3y+/4CdR0XNDnS6EYCyQhDdalZAEKtalaT7rveb4YimiIOJXVe
	ac6eCK+xL5rwFGzIXcf4WPz9vndQrr6ZEOW/K+s0glwF+O2QnAslELpSLkYnl2qichkzveEorjU
	Xfn4Bq4uGm0C3RK35vx5CS/XOZ/A5yulTewLO0nPk54lvtgUX5umWEMOJf0vPLc4debBju0EUVT
	WiLJPniNXbWpDHyPbbLRHQXqMl+eqphlNy2iTVBz8V1fXNURivX7zMkRjouEXnzq0wX3Sp4/Aq/
	jM5BV1lknmj6mU9Burh5kq6g5l0/weNU5pXZXc3040QZ1tplMukzS/d/sBDbnMWULerfReVg64D
	YK7jWxvq+Lb7akQLWkCNik51CBUunwlfn41FH0YzxQzhmlz9SDMYyKEkQWc7fwylbzOI8yZ9pOa
	e2rEN2OKETr7rClijPdbQg0x7gTTFhio=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
